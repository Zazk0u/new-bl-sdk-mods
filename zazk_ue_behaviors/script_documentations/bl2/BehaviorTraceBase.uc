//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class BehaviorTraceBase extends BehaviorBase abstract;

enum ETracePositionType
{
    TPT_Relative,
    TPT_RelativeWithRotation,
    TPT_RelativeWithViewRotation,
    TPT_RelativeWithVelocity,
    TPT_Absolute,
    TPT_AbsoluteWithRotation,
    TPT_AbsoluteWithViewRotation,
    TPT_AbsoluteWithVelocity
};

var ETracePositionType TracePositionType;
var Vector TraceStart;
var Vector TraceEnd;
var Vector TraceExtent;
var BehaviorContextData TraceContext;
var bool bTraceBullet;
var bool bTracePhysicsVolumes;
var bool bTraceSkipMovers;
var bool bTraceBlocking;
var bool bTraceLightProjectile;
var bool bTraceIgnoreNonBlockingTriggers;
var bool bTraceFieldVolumes;
var bool bTraceProjectiles;
var bool bTraceListener;
var bool bTraceWater;
var bool bTraceBlockingMesh;
var bool bTraceIgnoreBlockingMesh;
var bool bDoDebugTrace;
var float DebugTraceDuration;

function Actor GetTraceActor(Object ContextObject, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    local Actor TraceActor;

    TraceActor = Actor(GetBehaviorContext(TraceContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData));
    TraceActor = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveActorNotController(TraceActor);
    return TraceActor;
}

function int TraceFlag()
{
    local int Value;

    Value = Value | (bTraceBullet ? class'Actor'.const.TRACEFLAG_Bullet : 0);
    Value = Value | (bTracePhysicsVolumes ? class'Actor'.const.TRACEFLAG_PhysicsVolumes : 0);
    Value = Value | (bTraceSkipMovers ? class'Actor'.const.TRACEFLAG_SkipMovers : 0);
    Value = Value | (bTraceBlocking ? class'Actor'.const.TRACEFLAG_Blocking : 0);
    Value = Value | (bTraceLightProjectile ? class'Actor'.const.TRACEFLAG_LightProjectile : 0);
    Value = Value | (bTraceIgnoreNonBlockingTriggers ? class'Actor'.const.TRACEFLAG_IgnoreNonBlockingTriggers : 0);
    Value = Value | (bTraceFieldVolumes ? class'Actor'.const.TRACEFLAG_FieldVolumes : 0);
    Value = Value | (bTraceProjectiles ? class'Actor'.const.TRACEFLAG_Projectiles : 0);
    Value = Value | (bTraceListener ? class'Actor'.const.TRACEFLAG_Listener : 0);
    Value = Value | (bTraceWater ? class'Actor'.const.TRACEFLAG_Water : 0);
    Value = Value | (bTraceBlockingMesh ? class'Actor'.const.TRACEFLAG_BlockingMesh : 0);
    Value = Value | (bTraceIgnoreBlockingMesh ? class'Actor'.const.TRACEFLAG_IgnoreBlockingMesh : 0);
    return Value;
}

function ActivateBehaviorOutputLink(out BehaviorKernelInfo KernelInfo, bool HitSomething)
{
    if(HitSomething)
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 0);  
    }
    else
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

function int GetBoneIndex(Object HitObject, TraceHitInfo TraceHitInfo) 
{
    local int BoneIndex;

    BoneIndex = -1;
    if (TraceHitInfo.BoneName != '')
    {
        if (SkeletalMeshComponent(TraceHitInfo.HitComponent) != none) 
        {
            BoneIndex = SkeletalMeshComponent(TraceHitInfo.HitComponent).MatchRefBone(TraceHitInfo.BoneName);
        }
        else if (Pawn(HitObject) != none && Pawn(HitObject).Mesh != none) 
        {
            BoneIndex = Pawn(HitObject).Mesh.MatchRefBone(TraceHitInfo.BoneName);
        }
    }
    return BoneIndex;
}

function CalculateTrueTraceLocations(IWorldBody WorldBodyInterface, Actor TraceContextObject, out Vector TrueTraceStart, out Vector TrueTraceEnd) 
{
    local Rotator WorldBodyRotation;
    local Vector WorldBodyDirection;

    if(TracePositionType == TPT_Relative)
    {
        TrueTraceStart = TraceStart + WorldBodyInterface.GetWorldBodyLocation();
        TrueTraceEnd = TraceEnd + TrueTraceStart;                
    }
    else if (TracePositionType == TPT_RelativeWithRotation)
    {
        WorldBodyRotation = WorldBodyInterface.GetWorldBodyRotation();
        TrueTraceStart = WorldBodyInterface.GetWorldBodyLocation() + (TraceStart >> WorldBodyRotation);
        TrueTraceEnd = TrueTraceStart + (TraceEnd >> WorldBodyRotation);             
    }
    else if (TracePositionType == TPT_RelativeWithViewRotation)
    {
        WorldBodyRotation = WorldBodyInterface.GetWorldBodyRotation();
        TrueTraceStart = WorldBodyInterface.GetWorldBodyLocation() + (TraceStart >> WorldBodyRotation);
        if (Pawn(TraceContextObject) != none && Pawn(TraceContextObject).Controller != none) 
        {
            WorldBodyRotation = Pawn(TraceContextObject).Controller.Rotation;
        }
        TrueTraceEnd = TrueTraceStart + (TraceEnd >> WorldBodyRotation);             
    }
    else if (TracePositionType == TPT_RelativeWithVelocity)
    {
        WorldBodyDirection = Normal(WorldBodyInterface.GetWorldBodyVelocity());
        TrueTraceStart = WorldBodyInterface.GetWorldBodyLocation() + (TraceStart * WorldBodyDirection);
        TrueTraceEnd = TrueTraceStart + (TraceEnd * WorldBodyDirection); 
    }
    else if (TracePositionType == TPT_Absolute)
    {
        TrueTraceStart = TraceStart;
        TrueTraceEnd = TraceEnd;
    }
    else if (TracePositionType == TPT_AbsoluteWithRotation)
    {
        TrueTraceStart = TraceStart;
        WorldBodyRotation = WorldBodyInterface.GetWorldBodyRotation();
        TrueTraceEnd = TrueTraceStart + (TraceEnd >> WorldBodyRotation);             
    }
    else if (TracePositionType == TPT_AbsoluteWithViewRotation)
    {
        TrueTraceStart = TraceStart;
        WorldBodyRotation = WorldBodyInterface.GetWorldBodyRotation();
        if (Pawn(TraceContextObject) != none && Pawn(TraceContextObject).Controller != none) 
        {
            WorldBodyRotation = Pawn(TraceContextObject).Controller.Rotation;
        }
        TrueTraceEnd = TrueTraceStart + (TraceEnd >> WorldBodyRotation);             
    }
    else if (TracePositionType == TPT_AbsoluteWithVelocity)
    {
        TrueTraceStart = TraceStart;
        WorldBodyDirection = Normal(WorldBodyInterface.GetWorldBodyVelocity());
        TrueTraceEnd = TrueTraceStart + (TraceEnd * WorldBodyDirection); 
    }
}

defaultproperties
{
    TracePositionType=TPT_Relative
    TraceEnd=(X=0.0000000,Y=0.0000000,Z=-500.0000000)
    bTraceBullet = true
    bTraceLightProjectile = true
    bTraceIgnoreNonBlockingTriggers = true
    bTraceFieldVolumes = true
    bTraceProjectiles = true
    bTraceListener = true
    bTraceWater = true
    DebugTraceDuration=10.00000
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class PlayerBehavior_SetVelocity extends BehaviorBase; // ZazkBehaviorFramework.Default__PlayerBehavior_SetVelocity

var AttributeInitializationData Momentum;
var BehaviorContextData MomentumContext;
var Vector Direction;
var bool bVelocityRelativeToActorRotation;
var bool bOnlyIfCanJump;
var bool bResetVelocityZBeforeImpulse;
var bool bResetVelocityXYBeforeImpulse;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Vector Velocity, NewVelocity;
    local WillowPlayerPawn WillowPlayerPawn;
    local Object MomentumContextObject;
    local float MomentumValue;

    WillowPlayerPawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPlayerPawn(ContextObject);
    if(WillowPlayerPawn == none || (bOnlyIfCanJump && !WillowPlayerPawn.CanJump()))
    {
        return;
    }

    MomentumContextObject = GetBehaviorContext(MomentumContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    MomentumValue = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(Momentum, MomentumContextObject);

    Velocity = Normal(Direction) * MomentumValue;
    if(bVelocityRelativeToActorRotation)
    {
        Velocity = Velocity >> WillowPlayerPawn.GetWorldBodyRotation();
    }

    NewVelocity = WillowPlayerPawn.Velocity;
    if(bResetVelocityZBeforeImpulse)
    {
        NewVelocity.Z = 0.0000000;
    }

    if(bResetVelocityXYBeforeImpulse)
    {
        NewVelocity.X = 0.0000000;
        NewVelocity.Y = 0.0000000;
    }

    NewVelocity += Velocity;

    WillowPlayerPawn.Velocity = NewVelocity;
    WillowPlayerPawn.SetPhysics(Engine.Actor.EPhysics.PHYS_Falling);
}

defaultproperties
{
    Momentum=(BaseValueConstant=1000.000000)
    Direction=(X=0.0000000,Y=0.0000000,Z=1.0000000)
    bOnlyIfCanJump=true
}
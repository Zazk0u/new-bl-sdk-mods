//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetBodyHitRegionFromPawnWithBoneIndex extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetBodyHitRegionFromPawnWithBoneIndex // Thanks zeta. 

var Pawn Pawn;
var int BoneIndex;

protected event ApplyBehaviorToContext(Object ContextObject,out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Controller InstigatingController;
    local BodyHitRegionDefinition BodyHitRegionDefinition;

    if (Actor(ContextObject) != none)
    {
        InstigatingController = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(ContextObject);
        if (InstigatingController == none) 
        {
            InstigatingController = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(Actor(ContextObject).GetInstigator());
        }
    }

    BodyHitRegionDefinition = GetBodyHitRegion(InstigatingController);
    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, BodyHitRegionDefinition);
}

function BodyHitRegionDefinition GetBodyHitRegion(Controller InstigatingController)
{
    local TraceHitInfo HitInfo;
    local IHitRegionConsumer RegionConsumer;
    local BodyHitRegionDefinition HitRegion;

    if (Pawn == none || Pawn.Mesh == none || BoneIndex < 0)
    {
        return none;
    }

    HitInfo.BoneName = Pawn.Mesh.GetBoneName(BoneIndex);
    if (HitInfo.BoneName == '')
    {
        return none;
    }

    RegionConsumer = Pawn.QueryInterface(class'WillowGame.IHitRegionConsumer');
    if (RegionConsumer == none)
    {
        return none;
    }

    HitInfo.HitComponent = Pawn.Mesh;
    return RegionConsumer.GetHitRegionForTakenDamage(InstigatingController, HitInfo);
}

defaultproperties
{
    BoneIndex=-1
    //Output[0] = BodyHitRegionDefinition (BodyHitRegionDefinition)
}
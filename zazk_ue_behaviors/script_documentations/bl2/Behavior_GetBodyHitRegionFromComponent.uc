//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetBodyHitRegionFromComponent extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetBodyHitRegionFromComponent

var PrimitiveComponent Component;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IHitRegionConsumer RegionConsumer;
    local TraceHitInfo HitInfo;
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
    
    if (Component != none && Component.Owner != none) 
    {
        HitInfo.HitComponent = Component;
        RegionConsumer = Component.Owner.QueryInterface(class'IHitRegionConsumer');
        if (RegionConsumer != none) 
        {
            BodyHitRegionDefinition = RegionConsumer.GetHitRegionForTakenDamage(InstigatingController, HitInfo);
        }
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, BodyHitRegionDefinition);
}

defaultproperties
{
    //Output[0] = BodyHitRegionDefinition (BodyHitRegionDefinition)
}
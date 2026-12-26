//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetDefaultBodyHitRegion extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetDefaultBodyHitRegion

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IHitRegionInfoProvider RegionInfoProvider;
    local BodyHitRegionDefinition DefaultBodyHitRegionDefinition;
    local array<BodyHitRegionDefinition> AllBodyHitRegionDefinition;

    RegionInfoProvider = ContextObject.QueryInterface(class'IHitRegionInfoProvider');
    if (RegionInfoProvider != none) 
    {
        RegionInfoProvider.GetHitRegions(AllBodyHitRegionDefinition, DefaultBodyHitRegionDefinition);
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, DefaultBodyHitRegionDefinition);
}

defaultproperties
{
    //Output[0] = BodyHitRegionDefinition (BodyHitRegionDefinition)
}
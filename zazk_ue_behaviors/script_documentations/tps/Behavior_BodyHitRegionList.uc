//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_BodyHitRegionList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_BodyHitRegionList

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IHitRegionInfoProvider RegionInfoProvider;
    local BodyHitRegionDefinition IteratedBodyHitRegionDefinition;
    local array<BodyHitRegionDefinition> AllBodyHitRegionDefinition;
    local BodyHitRegionDefinition DefaultBodyHitRegionDefinition;
    local ObjectListIterationBehaviorData IterationData;

    RegionInfoProvider = ContextObject.QueryInterface(class'IHitRegionInfoProvider');
    if (RegionInfoProvider != none) 
    {
        IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
        RegionInfoProvider.GetHitRegions(AllBodyHitRegionDefinition, DefaultBodyHitRegionDefinition);

        IterationData.IteratedObject = DefaultBodyHitRegionDefinition;
        ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);

        foreach AllBodyHitRegionDefinition(IteratedBodyHitRegionDefinition)
        {
            if (IteratedBodyHitRegionDefinition != DefaultBodyHitRegionDefinition) 
            {
                IterationData.IteratedObject = IteratedBodyHitRegionDefinition;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        }
    }
}

defaultproperties
{
    IterationBPDEventName='ME_OnBehaviorBodyHitRegionListIteration'
}
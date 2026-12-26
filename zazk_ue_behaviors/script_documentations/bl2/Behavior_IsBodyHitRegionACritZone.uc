//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_IsBodyHitRegionACritZone extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_IsBodyHitRegionACritZone

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local BodyHitRegionDefinition BodyHitRegion;

    BodyHitRegion = BodyHitRegionDefinition(ContextObject);
    if (BodyHitRegion != none && BodyHitRegion.bCriticalHit) 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="BodyHitRegion Is A Crit Zone")
    //OutputLinks[1]=(LinkId=1,LinkDesc="BodyHitRegion Is Not A Crit Zone")
}
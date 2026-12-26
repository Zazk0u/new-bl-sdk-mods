//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_WasPawnLastDamageTakenACriticalHit extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_WasPawnLastDamageTakenACriticalHit

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPawn WillowPawn;
    local bool WasLastDamageACriticalHit;

    WillowPawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPawn(ContextObject);
    if (WillowPawn != none) 
    {
        WasLastDamageACriticalHit = WillowPawn.bWasLastDamageACriticalHit;
    }

    if (WasLastDamageACriticalHit) 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Last Damage Was A Critical Hit")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Last Damage Was Not A Critical Hit")
}
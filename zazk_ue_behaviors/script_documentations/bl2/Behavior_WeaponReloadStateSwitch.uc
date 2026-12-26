//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_WeaponReloadStateSwitch extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_WeaponReloadStateSwitch

var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowWeapon Weapon;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        switch (Weapon.GetReplicatedReloadState())
        {
            case WillowGame.WillowWeapon.EWeaponReloadState.RELOADSTATE_None:
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
                break;
            
            case WillowGame.WillowWeapon.EWeaponReloadState.RELOADSTATE_Reloading:
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
                break;
            
            case WillowGame.WillowWeapon.EWeaponReloadState.RELOADSTATE_Aborted:
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 2);
                break;
        
            default:
                break;
        }
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
}


defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Not Reloading")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Reloading")
    //OutputLinks[2]=(LinkId=2,LinkDesc="Aborted Reloading")
}
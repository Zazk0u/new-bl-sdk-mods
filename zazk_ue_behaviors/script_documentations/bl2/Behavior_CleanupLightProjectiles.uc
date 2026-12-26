//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_CleanupLightProjectiles extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_CleanupLightProjectiles

var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowWeapon Weapon;
    local WillowLightProjectileManager LightProjectileManager;
    local ILightProjectileManagerOwner LightProjectileManagerOwnerInterface;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon == none || Weapon.Instigator == none) 
    {
        return;
    }

    LightProjectileManagerOwnerInterface = Weapon.Instigator.QueryInterface(class'ILightProjectileManagerOwner');
    if (LightProjectileManagerOwnerInterface != none) 
    {
        LightProjectileManager = LightProjectileManagerOwnerInterface.GetLightProjMgrFor(Weapon);
        if (LightProjectileManager != none) 
        {
            LightProjectileManager.CleanupProjectiles();
        }
    }
}
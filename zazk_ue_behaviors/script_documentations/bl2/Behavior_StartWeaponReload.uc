//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_StartWeaponReload extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_StartWeaponReload

var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowWeapon Weapon;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        Weapon.StartReload(Weapon.CurrentFireMode);
    }
}
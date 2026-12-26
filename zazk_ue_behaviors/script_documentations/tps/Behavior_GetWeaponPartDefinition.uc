//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetWeaponPartDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetWeaponPartDefinition

var WillowWeaponTypes.EWeaponPartType PartType;
var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowWeapon Weapon;
    local WeaponPartDefinition WeaponPart;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        WeaponPart = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWeaponPartWithPartType(Weapon, PartType);
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, WeaponPart);
}

defaultproperties
{
    PartType = WP_Barrel
    //Output[0] = WeaponPartDefinition (WeaponPartDefinition)
}
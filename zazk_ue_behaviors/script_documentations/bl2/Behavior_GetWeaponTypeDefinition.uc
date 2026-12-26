//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetWeaponTypeDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetWeaponTypeDefinition

var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowWeapon Weapon;
    local WeaponTypeDefinition WeaponTypeDefinition;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        WeaponTypeDefinition = Weapon.DefinitionData.WeaponTypeDefinition;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, WeaponTypeDefinition);
}


defaultproperties
{
    //Output[0] = WeaponTypeDefinition (WeaponTypeDefinition)
}
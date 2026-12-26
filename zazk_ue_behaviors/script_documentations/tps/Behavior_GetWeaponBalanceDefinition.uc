//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetWeaponBalanceDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetWeaponBalanceDefinition

var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowWeapon Weapon;
    local InventoryBalanceDefinition WeaponBalanceDefinition;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        WeaponBalanceDefinition = Weapon.DefinitionData.BalanceDefinition;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, WeaponBalanceDefinition);
}


defaultproperties
{
    //Output[0] = WeaponBalanceDefinition (InventoryBalanceDefinition)
}
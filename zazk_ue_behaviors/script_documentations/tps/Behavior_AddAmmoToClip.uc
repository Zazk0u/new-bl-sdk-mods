//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_AddAmmoToClip extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_AddAmmoToClip

var bool bTakeFromAmmoPool;
var bool bUsePawnOffhandWeaponIfContextIsPawn;
var AttributeInitializationData AmmoToAdd;
var BehaviorContextData AmmoContext;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowWeapon Weapon;
    local Object AmmoContextObject;
    local int AmmoToAddValue, AddedAmmo;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        AmmoContextObject = GetBehaviorContext(AmmoContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        AmmoToAddValue = int(class'AttributeInitializationDefinition'.static.EvaluateInitializationData(AmmoToAdd, AmmoContextObject));
        AddedAmmo = class'ZazkBehaviorFramework.BehaviorUtils'.static.AddAmmoToClip(Weapon, AmmoToAddValue, bTakeFromAmmoPool);
    }
    
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishIntOutputVariable(KernelInfo, AddedAmmo);
}

defaultproperties
{
    //Output[0] = AddedAmmo (Int)
}
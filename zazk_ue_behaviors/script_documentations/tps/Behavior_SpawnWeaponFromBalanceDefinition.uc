//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SpawnWeaponFromBalanceDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SpawnWeaponFromBalanceDefinition

var WeaponBalanceDefinition WeaponBalanceDefinition;
// You could set this to false and use Behavior_bEquipWeapon instead.
var bool bEquipWeapon;
// Only seems to work if salvador's dualwield is active.
var bool bEquipInOffHand;
// Allow you to drop the weapon with the drop keybind.
var bool bCanThrowWeapon;
// If an AIPawn should drop the weapon on death.
var bool bDropWeaponOnDeath;
// The weapon's level, use the context's level if less than 0.
var int Gamestage;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    local IBodyPawn BodyPawnInterface;
    local WillowPawn Pawn;
    local WillowWeapon Weapon;

    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface == none)
    {
        Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, none);
        return;
    }

    Pawn = BodyPawnInterface.GetAWillowPawn();
    if(Pawn != none && Pawn.Role == Engine.Actor.ENetRole.ROLE_Authority)
    {
        Weapon = SpawnWeaponAndEquip(Pawn);
        Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, Weapon);
    }
}

function WillowWeapon SpawnWeaponAndEquip(WillowPawn Pawn)
{
    local WillowInventoryManager InventoryManager;
    local WillowWeapon Weapon;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.SpawnAndGiveScriptedWeapon(WeaponBalanceDefinition, Pawn, Gamestage);
    if (Weapon != none) 
    {
        Weapon.bDropOnDeath = bDropWeaponOnDeath;
        Weapon.bCanThrow = bCanThrowWeapon;
        if (bEquipWeapon) 
        {
            InventoryManager = WillowInventoryManager(Pawn.InvManager);
            if(InventoryManager != none)
            {
                InventoryManager.SetCurrentWeapon(Weapon, bEquipInOffHand ? 1 : 0);
            }
        }
    }
    return Weapon;
}

defaultproperties
{
    bEquipWeapon=true
    Gamestage=-1
    //Output[0] = Spawned Weapon (WillowWeapon)
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_EquipWeapon extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_EquipWeapon

var BehaviorContextData WeaponContext;
var bool bEquipInOffHand;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IBodyPawn BodyPawnInterface;
    local WillowPawn Pawn;
    local WillowInventoryManager InventoryManager;
    local WillowWeapon Weapon;

    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    Weapon = WillowWeapon(GetBehaviorContext(WeaponContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData));
    if(BodyPawnInterface == none || Weapon == none)
    {
        return;
    }

    Pawn = BodyPawnInterface.GetAWillowPawn();
    if(Pawn != none && Pawn.InvManager != none && Pawn.Role == Engine.Actor.ENetRole.ROLE_Authority)
    {
        InventoryManager = WillowInventoryManager(Pawn.InvManager);
        InventoryManager.SetCurrentWeapon(Weapon, bEquipInOffHand ? 1 : 0);
    }
}

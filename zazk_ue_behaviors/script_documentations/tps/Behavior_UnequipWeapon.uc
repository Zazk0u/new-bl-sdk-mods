//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_UnequipWeapon extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_UnequipWeapon

var bool bUnequipOffHand;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IBodyPawn BodyPawnInterface;
    local WillowPawn Pawn;
    local WillowInventoryManager InventoryManager;

    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface == none)
    {
        return;
    }

    Pawn = BodyPawnInterface.GetAWillowPawn();
    if(Pawn != none && Pawn.InvManager != none && Pawn.Role == Engine.Actor.ENetRole.ROLE_Authority)
    {
        InventoryManager = WillowInventoryManager(Pawn.InvManager);
        InventoryManager.SetCurrentWeapon(none, bUnequipOffHand ? 1 : 0);
    }
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_InventoryList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_InventoryList

enum EInventoryListType
{
    ILT_EquippedWeapons,                            // Equipped weapons.
    ILT_EquippedItems,                              // Equipped items aka grenade mod, artifact, class mod, shield.
    ILT_EquippedInventories,                        // Equipped weapons and items.
    ILT_BackpackInventories,                        // Backpack inventories, like weapons, items, consummable.
    ILT_AllInventories,                             // Backpack + Equipped weapons and items.
};


var EInventoryListType ListType;
// Iterate trought all Inventory of this class.
// An Inventory is something in your InventoryManager, like a weapon, shield, consummable...
var class<Inventory> InventoryClass;
// This Inventory is excluded from the Iteration.
var Inventory ExludedInventory;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPawn WillowPawn;
    local WillowInventoryManager InventoryManager;
    local Inventory IteratedInventory;
    local ObjectListIterationBehaviorData IterationData;

    WillowPawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPawn(ContextObject);
    if (WillowPawn == none) 
    {
        return;
    }

    InventoryManager = WillowInventoryManager(WillowPawn.InvManager);
    if (InventoryManager == none) 
    {
        return;
    }

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    if (ListType == ILT_EquippedWeapons || ListType == ILT_EquippedInventories || ListType == ILT_AllInventories) 
    {
        foreach InventoryManager.InventoryActors(InventoryClass, IteratedInventory, true)
        {
            if (IteratedInventory != ExludedInventory) 
            {
                IterationData.IteratedObject = IteratedInventory;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        }
    }
    if (ListType == ILT_EquippedItems || ListType == ILT_EquippedInventories || ListType == ILT_AllInventories) 
    {
        foreach InventoryManager.ItemActors(InventoryClass, IteratedInventory, true)
        {
            if (IteratedInventory != ExludedInventory) 
            {
                IterationData.IteratedObject = IteratedInventory;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        }
    }
    if (ListType == ILT_BackpackInventories || ListType == ILT_AllInventories) 
    {
        foreach InventoryManager.Backpack(IteratedInventory)
        {
            if (IteratedInventory != ExludedInventory && ClassIsChildOf(IteratedInventory.Class, InventoryClass)) 
            {
                IterationData.IteratedObject = IteratedInventory;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        }
    }
}

defaultproperties
{
    ListType=ILT_AllInventories
    InventoryClass=Class'Engine.Inventory'
    IterationBPDEventName='ME_OnBehaviorInventoryListIteration'
}
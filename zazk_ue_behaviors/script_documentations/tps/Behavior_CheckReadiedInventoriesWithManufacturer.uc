//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_CheckReadiedInventoriesWithManufacturer extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_CheckReadiedInventoriesWithManufacturer

var ManufacturerDefinition Manufacturer;
var class<WillowInventory> InventoryClass;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local int NumberOfReadiedInventoryWithManufacturer;
    local IBodyPawn BodyPawnInterface;
    local WillowPawn WillowPawn;

    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface != none)
    {
        WillowPawn = BodyPawnInterface.GetAWillowPawn();
        if(WillowPawn != none && WillowPawn.Role == Engine.Actor.ENetRole.ROLE_Authority)
        {
            NumberOfReadiedInventoryWithManufacturer = GetNumberOfReadiedInventoryWithManufacturer(WillowPawn);
        }
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, NumberOfReadiedInventoryWithManufacturer);
    if (NumberOfReadiedInventoryWithManufacturer > 0) 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

function int GetNumberOfReadiedInventoryWithManufacturer(WillowPawn WillowPawn)
{
    local int NumberOfReadiedInventoryWithManufacturer;
    local WillowInventoryManager InventoryManager;
    local WillowInventory Inventory;

    InventoryManager = WillowInventoryManager(WillowPawn.InvManager);
    if(InventoryManager == none)
    {
        return 0;
    }

    if (InventoryClass ==  class'Engine.WillowInventory' || ClassIsChildOf(InventoryClass, class'Engine.Weapon')) 
    {
        foreach InventoryManager.InventoryActors(InventoryClass, Inventory, true)
        {
            if (HasManufacturer(Inventory)) 
            {
                NumberOfReadiedInventoryWithManufacturer++;
            }
        }
    }
    if (InventoryClass ==  class'Engine.WillowInventory' || ClassIsChildOf(InventoryClass, class'WillowGame.WillowItem')) 
    {
        foreach InventoryManager.ItemActors(InventoryClass, Inventory, true)
        {
            if (HasManufacturer(Inventory)) 
            {
                NumberOfReadiedInventoryWithManufacturer++;
            }
        }
    }

    return NumberOfReadiedInventoryWithManufacturer;
}

function bool HasManufacturer(WillowInventory Inventory) 
{
    return Inventory != none && Inventory.GetManufacturer() == Manufacturer;
}

defaultproperties
{
    InventoryClass=class'Engine.WillowInventory';
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Has readied inventory with manufacturer.")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Doesn't have any readied inventory with manufacturer.")
    //Output[0] = Number Of Readied Inventory With Manufacturer (Int)
}
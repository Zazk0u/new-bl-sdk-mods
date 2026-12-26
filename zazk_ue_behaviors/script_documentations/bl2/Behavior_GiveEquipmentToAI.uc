//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GiveEquipmentToAI extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GiveEquipmentToAI

// AI can spawn a grenade projectile from their grenade mod using a Behavior_AIThrowProjectileAtTarget with bGrenade = True.
// AI will equip a shield but need to have a ShieldPoolDefinition set in their AIClassDefinition to have shield capacity.
var BehaviorUtils.EEquipmentType EquipmentType; // ZazkBehaviorFramework.BehaviorUtils.EEquipmentType
var BehaviorContextData AIContext;
var bool bDropEquipmentOnDeath;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local IBodyPawn BodyPawnInterface;
    local WillowPawn PawnGiverContext;
    local WillowAIPawn AIPawnReceiverContext;
    local Object AIPawnCandidate;
    local WillowInventory ItemToClone, SpawnedItem;

    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface == none)
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, SpawnedItem);
        return;
    }

    PawnGiverContext = BodyPawnInterface.GetAWillowPawn();
    if (PawnGiverContext == none) 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, SpawnedItem);
        return;
    }

    AIPawnCandidate = GetBehaviorContext(AIContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    AIPawnReceiverContext = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowAIPawn(AIPawnCandidate);
    if (AIPawnReceiverContext == none) 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, SpawnedItem);
        return;
    }

    ItemToClone = Class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveEquipmentWithEquipmentType(PawnGiverContext, EquipmentType);
    if (ItemToClone == none) 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, SpawnedItem);
        return;
    }

    SpawnedItem = SpawnItem(ItemToClone, PawnGiverContext, AIPawnReceiverContext);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, SpawnedItem);
}


protected function WillowInventory SpawnItem(WillowInventory ItemToClone, WillowPawn PawnGiver, WillowAIPawn AIPawnReceiver) 
{
    local Class<WillowInventory> SpawnClass;
    local WillowInventory SpawnedItem;

    if (WillowWeapon(ItemToClone) != none) 
    {
        SpawnClass = WillowWeapon(ItemToClone).DefinitionData.WeaponTypeDefinition.InventoryClass;
        SpawnedItem = WillowInventory(AIPawnReceiver.Spawn(SpawnClass, AIPawnReceiver));
        WillowWeapon(SpawnedItem).InitializeFromDefinitionData(WillowWeapon(ItemToClone).DefinitionData, none);
    }
    else 
    {
        SpawnClass = WillowItem(ItemToClone).DefinitionData.ItemDefinition.InventoryClass;
        SpawnedItem = WillowInventory(AIPawnReceiver.Spawn(SpawnClass, AIPawnReceiver));
        WillowItem(SpawnedItem).InitializeFromDefinitionData(WillowItem(ItemToClone).DefinitionData, none);
    }

    SpawnedItem.InvManager = AIPawnReceiver.InvManager;
    SpawnedItem.bDropOnDeath = bDropEquipmentOnDeath;
    SpawnedItem.GiveTo(AIPawnReceiver, true);
    return SpawnedItem;
}

defaultproperties
{
    EquipmentType=ET_Weapon
    //Output[0] = Spawned Item (WillowInventory)
}
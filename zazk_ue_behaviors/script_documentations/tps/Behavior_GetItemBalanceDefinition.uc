//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetItemBalanceDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetItemBalanceDefinition

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowItem WillowItem;
    local InventoryBalanceDefinition InventoryBalanceDefinition;

    WillowItem = WillowItem(ContextObject);
    if (WillowItem != none) 
    {
        InventoryBalanceDefinition = WillowItem.DefinitionData.BalanceDefinition;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, InventoryBalanceDefinition);
}

defaultproperties
{
    //Output[0] = ItemBalanceDefinition (InventoryBalanceDefinition)
}
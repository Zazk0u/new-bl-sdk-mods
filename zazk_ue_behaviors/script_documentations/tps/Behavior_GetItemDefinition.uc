//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetItemDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetItemDefinition

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowItem WillowItem;
    local ItemDefinition ItemDefinition;

    WillowItem = WillowItem(ContextObject);
    if (WillowItem != none) 
    {
        ItemDefinition = WillowItem.DefinitionData.ItemDefinition;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ItemDefinition);
}

defaultproperties
{
    //Output[0] = ItemDefinition (ItemDefinition)
}
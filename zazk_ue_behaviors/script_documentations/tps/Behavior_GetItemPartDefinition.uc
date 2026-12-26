//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetItemPartDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetItemPartDefinition

var WillowItemTypes.EItemPartType PartType;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowItem WillowItem;
    local ItemPartDefinition ItemPartDefinition;

    WillowItem = WillowItem(ContextObject);
    if (WillowItem != none) 
    {
        ItemPartDefinition = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveItemPartWithPartType(WillowItem, PartType);
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ItemPartDefinition);
}

defaultproperties
{
    //Output[0] = ItemPartDefinition (ItemPartDefinition)
}
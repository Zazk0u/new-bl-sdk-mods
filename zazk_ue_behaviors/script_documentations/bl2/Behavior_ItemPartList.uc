//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ItemPartList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ItemPartList

var bool bIncludeNameParts;
var ItemPartDefinition ExludedPart;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowItem ItemContext;
    local ItemPartDefinition IteratedPart;
    local ObjectListIterationBehaviorData IterationData;

    ItemContext = WillowItem(ContextObject);
    if (ItemContext == none) 
    {
        return;
    }

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach ItemContext.AllParts(ItemContext.DefinitionData, IteratedPart, bIncludeNameParts)
    {
        if (IteratedPart != ExludedPart) 
        {
            IterationData.IteratedObject = IteratedPart;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }
}

defaultproperties
{
    IterationBPDEventName='ME_OnBehaviorItemPartListIteration'
}
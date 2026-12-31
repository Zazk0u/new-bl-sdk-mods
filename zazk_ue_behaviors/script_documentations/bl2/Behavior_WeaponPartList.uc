//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_WeaponPartList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_WeaponPartList

var bool bIncludeNameParts;
var WeaponPartDefinition ExludedPart;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowWeapon WeaponContext;
    local WeaponPartDefinition IteratedPart;
    local ObjectListIterationBehaviorData IterationData;

    WeaponContext = WillowWeapon(ContextObject);
    if (WeaponContext == none) 
    {
        return;
    }

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach WeaponContext.AllParts(WeaponContext.DefinitionData, IteratedPart, bIncludeNameParts)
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
    IterationBPDEventName='ME_OnBehaviorWeaponPartListIteration'
}
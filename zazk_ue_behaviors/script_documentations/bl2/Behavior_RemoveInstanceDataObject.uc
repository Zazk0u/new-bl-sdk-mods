//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_RemoveInstanceDataObject extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_RemoveInstanceDataObject

var name InstanceDataName;
var Object InstanceDataObject;
var bool bPermanent;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IInstanceData InstanceDataInterface;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        class'InstanceDataHelper'.static.RemoveInstanceDataObject(InstanceDataInterface, InstanceDataObject, bPermanent);
    }
}

defaultproperties
{
    bPermanent=true
}
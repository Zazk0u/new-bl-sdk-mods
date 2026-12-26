//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetInstanceDataBool extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetInstanceDataBool

var name InstanceDataName;
var bool bAllowDuplicateNames;
var bool Bool;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local IInstanceData InstanceDataInterface;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceData.Name = InstanceDataName;
        InstanceData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Bool;
        InstanceData.Bool = Bool;
        InstanceDataInterface.SetInstanceData(InstanceData, bAllowDuplicateNames);
    }
}


defaultproperties
{
    bAllowDuplicateNames=false
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetInstanceDataVector extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetInstanceDataVector

var name InstanceDataName;
var bool bAllowDuplicateNames;
var Vector Vector;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local IInstanceData InstanceDataInterface;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceData.Name = InstanceDataName;
        InstanceData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Vector;
        InstanceData.Vector = Vector;
        InstanceDataInterface.SetInstanceData(InstanceData, bAllowDuplicateNames);
    }
}


defaultproperties
{
    bAllowDuplicateNames=false
}
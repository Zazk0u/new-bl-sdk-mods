//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_InstanceDataObjectList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_InstanceDataObjectList

var name InstanceDataName;
var Object ExludedInstanceData;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;
    local ObjectListIterationBehaviorData IterationData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface == none || !InstanceDataInterface.GetInstanceData(InstanceDataName, AllInstanceDatas)) 
    {
        return;
    }

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach AllInstanceDatas(InstanceData)
    {
        if (InstanceData.Object != none && InstanceData.Object != ExludedInstanceData) 
        {
            IterationData.IteratedObject = InstanceData.Object;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }
}

defaultproperties
{
    IterationBPDEventName='CE_OnBehaviorInstanceDataObjectListIteration'
}
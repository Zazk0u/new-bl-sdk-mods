//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetInstanceDataVector extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetInstanceDataVector

var name InstanceDataName;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Vector InstanceDataVector;
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceDataInterface.GetInstanceData(InstanceDataName, AllInstanceDatas);
        if (AllInstanceDatas.Length > 0) 
        {
            InstanceDataVector = AllInstanceDatas[0].Vector;
        }
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishVectorOutputVariable(KernelInfo, InstanceDataVector);  
}


defaultproperties
{
    //Output[0] = InstanceData Vector (Vector)
}
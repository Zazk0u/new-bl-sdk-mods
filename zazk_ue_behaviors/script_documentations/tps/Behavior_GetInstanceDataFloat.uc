//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetInstanceDataFloat extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetInstanceDataFloat

var name InstanceDataName;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local float InstanceDataFloat;
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceDataInterface.GetInstanceData(InstanceDataName, AllInstanceDatas);
        if (AllInstanceDatas.Length > 0) 
        {
            InstanceDataFloat = AllInstanceDatas[0].Float;
        }
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishFloatOutputVariable(KernelInfo, InstanceDataFloat);  
}


defaultproperties
{
    //Output[0] = InstanceData Float (Float)
}
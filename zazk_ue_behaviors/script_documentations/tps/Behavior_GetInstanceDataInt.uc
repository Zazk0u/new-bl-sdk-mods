//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetInstanceDataInt extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetInstanceDataInt

var name InstanceDataName;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local int InstanceDataInt;
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceDataInterface.GetInstanceData(InstanceDataName, AllInstanceDatas);
        if (AllInstanceDatas.Length > 0) 
        {
            InstanceDataInt = AllInstanceDatas[0].Int;
        }
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishIntOutputVariable(KernelInfo, InstanceDataInt);  
}


defaultproperties
{
    //Output[0] = InstanceData Int (Int)
}
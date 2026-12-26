//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_HasInstanceDataBool extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_HasInstanceDataBool

var name InstanceDataName;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local bool InstanceDataBool;
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceDataInterface.GetInstanceData(InstanceDataName, AllInstanceDatas);
        foreach AllInstanceDatas(InstanceData)
        {
            InstanceDataBool = InstanceData.Bool;
            if (InstanceDataBool == false) 
            {
                break;
            }
        }
    }

    if (InstanceDataBool) 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Instance Data Bool Is True")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Instance Data Bool Is False")
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_HasInstanceDataObject extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_HasInstanceDataObject

var name InstanceDataName;
var Object SpecificObject;
var bool bCheckAnyObject;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local bool HasInstanceDataObject;
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface != none) 
    {
        InstanceDataInterface.GetInstanceData(InstanceDataName, AllInstanceDatas);
        foreach AllInstanceDatas(InstanceData)
        {
            if (InstanceData.Object == SpecificObject || (bCheckAnyObject && InstanceData.Object != none)) 
            {
                HasInstanceDataObject = true;
                break;
            }
        }
    }

    if (HasInstanceDataObject) 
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
    //OutputLinks[0]=(LinkId=0,LinkDesc="Instance Data Has Object")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Instance Data Doesn't Have Object")
}
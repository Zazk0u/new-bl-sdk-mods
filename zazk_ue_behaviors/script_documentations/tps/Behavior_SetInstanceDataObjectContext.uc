//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetInstanceDataObjectContext extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetInstanceDataObjectContext
// Nearly the same as the vanilla behavior with the added benefit of allowing duplicated names.

var name InstanceDataName;
var bool bAllowDuplicateNames;
var bool bDeleteByOwner;
var BehaviorContextData ObjectContext;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local IInstanceData InstanceDataInterface;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface == none) 
    {
        return;
    }

    InstanceData.Name = InstanceDataName;
    InstanceData.Object = GetBehaviorContext(ObjectContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    InstanceData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Object;
    if (InstanceData.Object != none) 
    {
        if (Actor(InstanceData.Object) != none) 
        {
            InstanceData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Actor;
        }
        else if (ActorComponent(InstanceData.Object) != none)  
        {
            InstanceData.Type = Engine.IInstanceData.EInstanceDataType.IDT_ActorComponent;
            InstanceData.ComponentData.Component = ActorComponent(InstanceData.Object);
            InstanceData.Object = none;
        }
    }
    InstanceDataInterface.SetInstanceData(InstanceData, bAllowDuplicateNames);
}


defaultproperties
{
    bAllowDuplicateNames=false
}
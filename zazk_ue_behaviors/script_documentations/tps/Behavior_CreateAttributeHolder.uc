//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_CreateAttributeHolder extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_CreateAttributeHolder
// Create a ZazkBehaviorFramework.AttributeHolder and store it as an InstanceData on the context.
// The AttributeHolder has an attribute 'ValueAttribute' field, you can use a InstanceDataContextResolver/ObjectPropertyAttributeValueResolver to get the value.
// This is mostly useful for projectiles since there is no way to store attributes on them normally, you should use DesignerAttribute/NounAttribute for pawns/weapons instead.

struct AttributeData 
{
    var name InstanceDataName;
    var AttributeInitializationData BaseValue;
};

var array<AttributeData> AllAttributes;
var BehaviorContextData BaseValueContext;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IInstanceData InstanceDataInterface;
    local Object BaseValueContextObject;
    local AttributeData AttributeData;
    local Array<InstanceDataUnion> OutInstanceData;
    local FloatAttributeHolder AttributeHolder;
    local InstanceDataUnion InstanceData;

    InstanceDataInterface = ContextObject.QueryInterface(class'IInstanceData');
    if (InstanceDataInterface == none) 
    {
        return;
    }

    BaseValueContextObject = GetBehaviorContext(BaseValueContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    foreach AllAttributes(AttributeData)
    {
        if (AttributeData.InstanceDataName == '' || InstanceDataInterface.GetInstanceData(AttributeData.InstanceDataName, OutInstanceData)) 
        {
            continue;
        }

        AttributeHolder = new Class'ZazkBehaviorFramework.FloatAttributeHolder';
        AttributeHolder.ValueAttribute = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(AttributeData.BaseValue, BaseValueContextObject);

        InstanceData.Name = AttributeData.InstanceDataName;
        InstanceData.Object = AttributeHolder;
        InstanceData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Object;
        InstanceDataInterface.SetInstanceData(InstanceData);
    }
}
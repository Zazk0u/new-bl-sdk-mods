//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetAttributeBaseValue extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetAttributeBaseValue

struct AttributeData 
{
    var AttributeDefinitionBase AttributeToModify;
    var AttributeInitializationData Value;
};

var array<AttributeData> AllAttributesToModify;
var AttributeDefinitionBase AttributeToModify;
var AttributeInitializationData Value;
var BehaviorContextData ValueContext;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Object ValueContextObject;
    local AttributeData AttributeData;

    ValueContextObject = GetBehaviorContext(ValueContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);

    if (AttributeToModify != none) 
    {
        AttributeData = MakeAttributeData(AttributeToModify, Value);
        SetBaseValueForAttributeData(ContextObject, ValueContextObject, AttributeData);
    }

    foreach AllAttributesToModify(AttributeData)
    {
        SetBaseValueForAttributeData(ContextObject, ValueContextObject, AttributeData);
    }
}

protected function AttributeData MakeAttributeData(AttributeDefinitionBase Attribute, out AttributeInitializationData Value) 
{
    local AttributeData AttributeData;
    
    AttributeData.AttributeToModify = Attribute;
    AttributeData.Value = Value;
    return AttributeData;
}

protected function SetBaseValueForAttributeData(Object ContextObject, Object ValueContextObject, out AttributeData AttributeData) 
{
    local float Value;

    if (AttributeData.AttributeToModify != none) 
    {
        Value = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(AttributeData.Value, ValueContextObject);
        AttributeData.AttributeToModify.SetAttributeBaseValue(ContextObject, Value);
    }
}
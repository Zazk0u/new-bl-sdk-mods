//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetConditionalValue extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetConditionalValue

var array<ExpressionEvaluator> AllConditions;
var AttributeInitializationData ValueIfTrue;
var AttributeInitializationData ValueIfFalse;
var BehaviorContextData ValueContext;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Object ValueContextObject;
    local float Value;

    ValueContextObject = GetBehaviorContext(ValueContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    if (class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllExpressions(AllConditions, ContextObject)) 
    {
        Value = class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(ValueIfTrue, ValueContextObject);
    }
    else 
    {
        Value = class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(ValueIfFalse, ValueContextObject);
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishFloatOutputVariable(KernelInfo, Value);
}

defaultproperties
{
    //Output[0] = Value (Float)
}
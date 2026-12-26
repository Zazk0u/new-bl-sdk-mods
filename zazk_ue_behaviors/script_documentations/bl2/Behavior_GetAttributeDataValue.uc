//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetAttributeDataValue extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetAttributeDataValue

var AttributeInitializationData Value;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    Class'GearboxFramework.BehaviorKernel'.static.PublishFloatOutputVariable(KernelInfo, class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(Value, ContextObject));
}

defaultproperties
{
    //Output[0] = Value (Float)
}
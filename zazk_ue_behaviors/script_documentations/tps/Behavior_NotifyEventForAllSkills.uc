//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_NotifyEventForAllSkills extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_NotifyEventForAllSkills

var array<SkillDefinition> AllSpecificSkillsToNotify; // Notify any skill with one of the SkillDefinitions, notify all skills if empty.
var name EventName;
var Object OutputObject;
var bool OutputBool;
var int OutputInt;
var float OutputFloat;
var Vector OutputVector;
var int LinkID;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Controller Controller;
    local array<BehaviorVariableValue> AllParameters;

    if (EventName != '' && class'ZazkbehaviorFramework.BehaviorUtils'.static.GetControllerFromContext(ContextObject, Controller))
    {
        AllParameters.Length = 6;
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[0], Controller);
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[1], OutputObject);
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetBoolBehaviorVariable(AllParameters[2], OutputBool);
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetIntBehaviorVariable(AllParameters[3], OutputInt);
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetFloatBehaviorVariable(AllParameters[4], OutputFloat);
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetVectorBehaviorVariable(AllParameters[5], OutputVector);
        class'ZazkbehaviorFramework.BehaviorEventUtils'.static.NotifyEventForAllSkills(Controller, EventName, AllSpecificSkillsToNotify, AllParameters, LinkID);
    }
}

defaultproperties
{
    LinkID=0
}
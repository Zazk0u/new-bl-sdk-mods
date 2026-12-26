//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
// Base behavior class to iterate objects.
// Iterated objects are evaluated with ExpressionEvaluators and behaviors are run on them if they succeeded.
// BehaviorContext for the BehaviorListIterationCondition's Behaviors are:
// BCONTEXT_Self                    = Iterated Object
// BCONTEXT_MyInstigator            = Self Object
// BCONTEXT_OtherEventParticipant   = Context Object
// Additionally the iterated object can be outputed with a remote BPD event.
class ObjectListIterationBehaviorBase extends BehaviorBase abstract;

struct BehaviorListIterationCondition
{
    var int ConditionId;
    var array<ExpressionEvaluator> Conditions;
    var array<BehaviorBase> Behaviors;

    structdefaultproperties
    {
        ConditionId=0
        Conditions=()
        Behaviors=()
    }
};

// Similar to Behavior_Conditional's BehaviorCondition with the added benefit of using an array of ExpressionEvaluator.
var array<BehaviorListIterationCondition> AllConditions;

// Call an event on the Outer BPD each iteration that output the iterated object, false by default for performance.
var bool bCallIterationBPDEvent;

// An event using this name get called on the Outer BPD When iterating each object, the iterated object is outputed as the index 0 parameter of the event.
// Similar to Behavior_Conditional, the ConditionId of each BehaviorCondition is used for the event LinkID. 
// If all condition fails, it use the highest ConditionId + 1 for the LinkID.
var name IterationBPDEventName;

protected function ApplyOnIteratedObject(
    out BehaviorKernelInfo KernelInfo, 
    ObjectListIterationBehaviorData IterationData, 
    Object ContextObject, 
    Object SelfObject, 
    Object MyInstigatorObject, 
    Object OtherEventParticipantObject, 
    BehaviorParameters EventData
)
{
    local BehaviorListIterationCondition Condition;
    local bool SucceededAnyCondition;
    local int MaxConditionID;

    if (AllConditions.Length == 0) 
    {
        if (bCallIterationBPDEvent) 
        {
            PublishObject(KernelInfo, SelfObject, 0, IterationBPDEventName, IterationData);
        }
        return;
    }

    foreach AllConditions(Condition)
    {
        if(Condition.ConditionId > MaxConditionID)
        {
            MaxConditionID = Condition.ConditionId;
        }

        if(class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllExpressions(Condition.Conditions, IterationData.IteratedObject))
        {
            Class'Engine.BehaviorBase'.static.RunBehaviors(Condition.Behaviors, IterationData.IteratedObject, SelfObject, ContextObject, EventData);
            if (bCallIterationBPDEvent) 
            {
                PublishObject(KernelInfo, SelfObject, Condition.ConditionId, IterationBPDEventName, IterationData);
            }
            SucceededAnyCondition = true;
        }        
    }
    
    if (!SucceededAnyCondition) 
    {
        if (bCallIterationBPDEvent) 
        {
            PublishObject(KernelInfo, SelfObject, MaxConditionID + 1, IterationBPDEventName, IterationData);
        }
    }
}

protected function PublishObject(out BehaviorKernelInfo KernelInfo, Object SelfObject, int LinkID, name EventName, ObjectListIterationBehaviorData IterationData)
{
    local array<BehaviorVariableValue> AllParameters;

    GetAllParametersForBPDEvent(KernelInfo, SelfObject, LinkID, EventName, IterationData, AllParameters);
    class'ZazkBehaviorFramework.BehaviorEventUtils'.static.NotifyEventForOuterBPD(self, SelfObject, EventName, AllParameters, LinkID);
}

protected function GetAllParametersForBPDEvent(out BehaviorKernelInfo KernelInfo, Object SelfObject, int LinkID, name EventName, ObjectListIterationBehaviorData IterationData, out array<BehaviorVariableValue> AllParameters) 
{
    local BehaviorVariableValue Parameter;

    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(Parameter, IterationData.IteratedObject);
    AllParameters.AddItem(Parameter);
}

defaultproperties
{
    IterationBPDEventName='CE_OnBehaviorObjectListIteration'
}
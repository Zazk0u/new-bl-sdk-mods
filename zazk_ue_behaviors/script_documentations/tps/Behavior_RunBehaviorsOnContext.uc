//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_RunBehaviorsOnContext extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_RunBehaviorsOnContext

var array<BehaviorBase> AllBehaviors;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    RunBehaviors(AllBehaviors, ContextObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
}
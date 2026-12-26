//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorAcceleration extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorAcceleration

var Vector NewAcceleration;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Actor.Acceleration = NewAcceleration;
    }
}
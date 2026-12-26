//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorVelocity extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorVelocity

var Vector NewVelocity;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Actor.Velocity = NewVelocity;
    }
}
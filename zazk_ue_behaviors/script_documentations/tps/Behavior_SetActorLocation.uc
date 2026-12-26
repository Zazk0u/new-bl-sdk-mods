//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorLocation extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorLocation

var Vector NewLocation;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Actor.SetLocation(NewLocation);
    }
}
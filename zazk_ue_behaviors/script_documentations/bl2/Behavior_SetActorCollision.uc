//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorCollision extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorCollision

var bool bCollideWithActors;
var bool bBlockActors;
var bool bIgnoreEncroachers;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Actor.SetCollision(bCollideWithActors, bBlockActors, bIgnoreEncroachers);
    }
}
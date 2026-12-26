//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorCollideWithWorld extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorCollideWithWorld

var bool bCollideWithWorld;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Actor.bCollideWorld = bCollideWithWorld;
    }
}
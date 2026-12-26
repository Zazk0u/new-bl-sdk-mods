//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorRotation extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorRotation

var Rotator NewRotation;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Actor Actor;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Actor.SetRotation(NewRotation);
    }
}

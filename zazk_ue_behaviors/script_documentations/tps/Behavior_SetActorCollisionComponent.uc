//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorCollisionComponent extends Behavior_UpdateCollision; // ZazkBehaviorFramework.Default__Behavior_SetActorCollisionComponent

var PrimitiveComponent NewPrimitiveComponent;

protected function ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Actor Actor;

    Actor = Actor(ContextObject);
    if(Actor != none)
    {
        Actor.CollisionComponent = NewPrimitiveComponent;
        Actor.CollisionChanged();
        super.ApplyBehaviorToContext(ContextObject, KernelInfo, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    }
}
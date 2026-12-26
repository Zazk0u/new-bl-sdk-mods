//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetActorRotationTowardLocation extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetActorRotationTowardLocation

var Vector Location;
var Rotator RotationOffSet;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Actor Actor;
    local Vector Direction;
    local Rotator NewRotation;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Direction = Normal(Location - Actor.Location);
        NewRotation = Rotator(Direction) + RotationOffSet;
        Actor.SetRotation(NewRotation);
    }

}

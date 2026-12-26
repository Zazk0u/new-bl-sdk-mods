//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetOwner extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetOwner

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;
    local Actor Owner;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Owner = Actor.Owner;
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, Owner);
}

defaultproperties
{
    //Output[0] = Owner (Actor)
}
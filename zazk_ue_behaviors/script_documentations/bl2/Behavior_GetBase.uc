//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetBase extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetBase

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;
    local Actor Base;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Base = Actor.Base;
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, Base);
}


defaultproperties
{
    //Output[0] = Base (Actor)
}
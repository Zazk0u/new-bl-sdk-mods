//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetInstigator extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetInstigator

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Actor Actor;
    local Pawn Instigator;

    Actor = Actor(ContextObject);
    if (Actor != none) 
    {
        Instigator = Actor.Instigator;
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, Instigator);
}


defaultproperties
{
    //Output[0] = Instigator (Pawn)
}
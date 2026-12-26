//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetAITarget extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetAITarget

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowMind WillowMind;
    local Actor Target;

    WillowMind = WillowMind(class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(ContextObject));
    if (WillowMind != none && WillowMind.GetAIComponent() != none) 
    {
        Target = WillowMind.GetAIComponent().GetTarget();
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, Target);
}


defaultproperties
{
    //Output[0] = Target (Actor)
}
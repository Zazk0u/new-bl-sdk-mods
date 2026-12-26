//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_NotifyInstinctSkillAction extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_NotifyInstinctSkillAction

// ISA_KilledEnemy can be used to trigger killskils, beware this can also trigger fake killskills, 
// if that happen, using a delay before this behavior will fix that.
var WillowPlayerController.EInstinctSkillActions SkillAction;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowPlayerController WPC;

    WPC = WillowPlayerController(class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(ContextObject));
    if(WPC != none)
    {
        WPC.NotifyInstinctSkillAction(SkillAction);
    }
}

defaultproperties
{
    SkillAction=ISA_KilledEnemy
}
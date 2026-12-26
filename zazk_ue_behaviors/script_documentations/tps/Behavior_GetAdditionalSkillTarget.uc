//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetAdditionalSkillTarget extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetAdditionalSkillTarget

var SkillDefinition SpecificSkill;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Skill Skill;
    local Controller Controller;
    local Object AdditionalSkillTarget;

    if (SpecificSkill != none) 
    {
        if (class'ZazkBehaviorFramework.BehaviorUtils'.static.GetControllerFromContext(ContextObject, Controller)) 
        {
            Skill = WillowGameInfo(GetWorldInfo().Game).GetSkillManager().GetActiveSkillForInstigatorByDefinition(Controller, SpecificSkill);
        }
    }
    else 
    {
        Skill = Skill(ContextObject);
    }

    if (Skill != none) 
    {
        AdditionalSkillTarget = Skill.AdditionalSkillTarget;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, AdditionalSkillTarget);
}

defaultproperties
{
    //Output[0] = AdditionalSkillTarget (Object)
}
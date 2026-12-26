class Behavior_DeactivateAllSkillsOfDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_DeactivateAllSkillsOfDefinition

var SkillDefinition SkillToDeactivate;
var bool bIgnoreSkillInstigator;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Controller Controller;
    local SkillEffectManager SkillManager;
    local array<Skill> CopyOfActiveSkills;
    local Skill Skill;

    if (SkillToDeactivate != none && class'ZazkbehaviorFramework.BehaviorUtils'.static.GetControllerFromContext(ContextObject, Controller))
    {
        SkillManager = WillowGameInfo(Controller.WorldInfo.Game).GetSkillManager();
        CopyOfActiveSkills = SkillManager.ActiveSkills;

        foreach CopyOfActiveSkills(Skill)
        {
            if (
                Skill.Definition == SkillToDeactivate 
                && Skill.GetSkillState() != WillowGame.SkillDefinition.ESkillState.SKILL_Deactivated 
                && (bIgnoreSkillInstigator || Controller == Skill.SkillInstigator)
            ) 
            {
                Skill.Deactivate();
            }
        }
    }
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SkillList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SkillList

var class<Skill> SkillClass;
var SkillDefinition SkillDefinition;
var Skill ExludedSkill;
var bool bIgnoreSkillInstigator;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local array<Skill> CopyOfActiveSkills;
    local Skill Skill;
    local ObjectListIterationBehaviorData IterationData;
    local Controller Controller;

    Controller = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(ContextObject);
    CopyOfActiveSkills = WillowGameInfo(GetWorldInfo().Game).GetSkillManager().ActiveSkills;

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach CopyOfActiveSkills(Skill)
    {
        if (
            (SkillDefinition == none || SkillDefinition == Skill.Definition)
            && (bIgnoreSkillInstigator || Controller == Skill.SkillInstigator)
            && (Skill != ExludedSkill)
            && (ClassIsChildOf(Skill.Class, SkillClass))
        ) 
        {
            IterationData.IteratedObject = Skill;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }
}

defaultproperties
{
    IterationBPDEventName='CE_OnBehaviorSkillListIteration'
    SkillClass=class'Skill'
}
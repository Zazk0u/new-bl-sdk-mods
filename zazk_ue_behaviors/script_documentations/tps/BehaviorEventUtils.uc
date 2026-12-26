//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class BehaviorEventUtils extends Object abstract;

static function NotifyEvent(Object EventContext, name EventName, BehaviorProviderDefinition Provider, out optional Array<BehaviorVariableValue> AllParameters, optional int LinkId = 0) 
{
    local BehaviorConsumerHandle ConsumerHandle;
    local IBehaviorConsumer BehaviorConsumerInterface;

    if (EventContext == none || Provider == none) 
    {
        return;
    }
    
    BehaviorConsumerInterface = EventContext.QueryInterface(class'IBehaviorConsumer');
    if (BehaviorConsumerInterface != none) 
    {
        ConsumerHandle = BehaviorConsumerInterface.GetBehaviorConsumerHandle();
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorEventFromScript(ConsumerHandle, Provider, EventName, LinkID, AllParameters);
    }
}

static function NotifyEventForOuterBPD(Object OuterContext, Object EventContext, name EventName, out optional Array<BehaviorVariableValue> AllParameters, optional int LinkId = 0) 
{
    local BehaviorProviderDefinition Provider;

    if (OuterContext == none || EventContext == none) 
    {
        return;
    }

    Provider = BehaviorProviderDefinition(OuterContext.Outer);
    if (Provider != none) 
    {
        NotifyEvent(EventContext, EventName, Provider, AllParameters, LinkID);
    }
}

static function BroadcastEvent(Object EventContext, name EventName, out optional Array<BehaviorProviderDefinition> ProvidersToBroadcast, out optional Array<BehaviorVariableValue> AllParameters, optional int LinkId = 0) 
{
    local BehaviorConsumerHandle ConsumerHandle;
    local IBehaviorConsumer BehaviorConsumerInterface;

    if (EventContext == none) 
    {
        return;
    }
    
    BehaviorConsumerInterface = EventContext.QueryInterface(class'IBehaviorConsumer');
    if (BehaviorConsumerInterface != none) 
    {
        ConsumerHandle = BehaviorConsumerInterface.GetBehaviorConsumerHandle();
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().BroadcastBehaviorEventFromScript(ConsumerHandle, EventName, ProvidersToBroadcast, LinkID, AllParameters);
    }
}

static function NotifyEventForSkillDefinition(SkillDefinition Definition, Controller Controller, name EventName, out optional Array<BehaviorVariableValue> AllParameters, optional int LinkId = 0) 
{
    local SkillEffectManager SkillManager;
    local Skill Skill;
    local BehaviorConsumerHandle ConsumerHandle;
    local BehaviorKernel BehaviorKernel;

    if (Controller == none || Definition == none) 
    {
        return;
    }
    
    SkillManager = WillowGameInfo(Controller.WorldInfo.Game).GetSkillManager();
    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    Skill = SkillManager.GetActiveSkillForInstigatorByDefinition(Controller, Definition);
    if (Skill.Definition.BehaviorProviderDefinition != none) 
    {
        ConsumerHandle = Skill.GetBehaviorConsumerHandle();
        BehaviorKernel.ActivateBehaviorEventFromScript(ConsumerHandle, Skill.Definition.BehaviorProviderDefinition, EventName, LinkId, AllParameters);  
    }
}

static function NotifyEventForAllSkills(Controller Controller, name EventName, out optional array<SkillDefinition> AllSkillsToNotify, out optional Array<BehaviorVariableValue> AllParameters, optional int LinkId = 0)
{
    local SkillEffectManager SkillManager;
    local Skill Skill;
    local BehaviorConsumerHandle ConsumerHandle;
    local BehaviorKernel BehaviorKernel;

    if (Controller == none) 
    {
        return;
    }
    
    SkillManager = WillowGameInfo(Controller.WorldInfo.Game).GetSkillManager();
    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    foreach SkillManager.ActiveSkills(Skill)
    {
        if (
            Skill.SkillInstigator == Controller 
            && Skill.Definition.BehaviorProviderDefinition != none 
            && (AllSkillsToNotify.Length == 0 || AllSkillsToNotify.Find(Skill.Definition) != -1)
        ) 
        {
            ConsumerHandle = Skill.GetBehaviorConsumerHandle();
            BehaviorKernel.ActivateBehaviorEventFromScript(ConsumerHandle, Skill.Definition.BehaviorProviderDefinition, EventName, LinkId, AllParameters);  
        }
    }
}

static function NotifyGrenadeProjectileThrowSkillsEvent(Object Context, name EventName, WillowProjectile GrenadeProjectile, bool bIsFromGrenadeThrowAnimation) 
{
    local Controller Controller;
    local array<BehaviorVariableValue> AllParameters;

    if (class'ZazkbehaviorFramework.BehaviorUtils'.static.GetControllerFromContext(Context, Controller)) 
    {
        AllParameters.Length = 3;
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[0], Controller);                  // Controller
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[1], GrenadeProjectile);           // WillowProjectile
        Class'GearboxFramework.BehaviorProviderDefinition'.static.SetBoolBehaviorVariable(AllParameters[2], bIsFromGrenadeThrowAnimation);  // Bool
        NotifyEventForAllSKills(Controller, EventName,, AllParameters);
    }
}
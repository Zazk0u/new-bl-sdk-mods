//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetProjectileDefinition extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetProjectileDefinition

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local ProjectileDefinition ProjectileDefinition;
    
    if (WillowProjectile(ContextObject) != none) 
    {
        ProjectileDefinition = WillowProjectile(ContextObject).Definition;
    }
    else if (WillowItem(ContextObject) != none) 
    {
        ProjectileDefinition = WillowItem(ContextObject).GetProjectileDefinition();
    }
    else if (WillowWeapon(ContextObject) != none) 
    {
        ProjectileDefinition = WillowWeapon(ContextObject).GetFiringModeDefinition().ProjectileDefinition;
    }
    else if (WillowAIPawn(ContextObject) != none) 
    {
        ProjectileDefinition = WillowAIPawn(ContextObject).GetCurrentProjectile();
    }
    else if (WillowPlayerController(ContextObject) != none) 
    {
        ProjectileDefinition = WillowPlayerController(ContextObject).GetCurrentProjectileDefinition();
    }
    else if (FiringModeDefinition(ContextObject) != none) 
    {
        ProjectileDefinition = FiringModeDefinition(ContextObject).ProjectileDefinition;
    }
    else if (GrenadeModDefinition(ContextObject) != none) 
    {
        ProjectileDefinition = GrenadeModDefinition(ContextObject).DefaultProjectileDefinition;
    }
    else if (GrenadeModPartDefinition(ContextObject) != none) 
    {
        ProjectileDefinition = GrenadeModPartDefinition(ContextObject).CustomProjectileDefinition;
    }
    
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ProjectileDefinition);
}

defaultproperties
{
    //Output[0] = ProjectileDefinition (ProjectileDefinition)
}
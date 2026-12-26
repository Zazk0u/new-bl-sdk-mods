//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetWeaponFiringModeData extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetWeaponFiringModeData

var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowWeapon Weapon;
    local FiringModeDefinition FiringModeDefinition;
    local ProjectileDefinition ProjectileDefinition;
    local ParticleSystem ParticleSystemTemplate;
    local DamageTypeDefinition DamageTypeDefinition;
    local ExplosionDefinition ExplosionDefinition;
    local int WeaponFireType;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon == none) 
    {
        PublishOutputs(KernelInfo, FiringModeDefinition, ProjectileDefinition, ParticleSystemTemplate, ExplosionDefinition, WeaponFireType);
        return;
    }

    FiringModeDefinition = Weapon.GetFiringModeDefinition();

    if (FiringModeDefinition != none) 
    {
        ProjectileDefinition = FiringModeDefinition.ProjectileDefinition;
        DamageTypeDefinition = FiringModeDefinition.DamageTypeDefinition;
        ParticleSystemTemplate = FiringModeDefinition.PartSysTemplate;

        if (FiringModeDefinition.ConditionalPartSysTemplate != none) 
        {
            ParticleSystemTemplate = FiringModeDefinition.ConditionalPartSysTemplate.GetParticleEffect(Weapon);
        }

        if (FiringModeDefinition.ExplosionOverrideDefinition != none) 
        {
            ExplosionDefinition = FiringModeDefinition.ExplosionOverrideDefinition.GetExplosion(Weapon);
        }

        switch (FiringModeDefinition.FireType)
        {
            case WillowGame.FiringModeDefinition.EWillowWeaponFireType.EWWFT_Bullet:
                WeaponFireType = 0;
                break;
            case WillowGame.FiringModeDefinition.EWillowWeaponFireType.EWWFT_Beam:
                WeaponFireType = 1;
                break;
            case WillowGame.FiringModeDefinition.EWillowWeaponFireType.EWWFT_Rocket:
                WeaponFireType = 2;
                break;
            case WillowGame.FiringModeDefinition.EWillowWeaponFireType.EWWFT_HitScan:
                WeaponFireType = 3;
                break;
        
            default:
                break;
        }
    }

    PublishOutputs(KernelInfo, FiringModeDefinition, ProjectileDefinition, ParticleSystemTemplate, ExplosionDefinition, WeaponFireType);
}

function PublishOutputs(
    out BehaviorKernelInfo KernelInfo,
    FiringModeDefinition FiringModeDefinition, 
    ProjectileDefinition ProjectileDefinition,
    ParticleSystem ParticleSystemTemplate,
    ExplosionDefinition ExplosionDefinition,
    int WeaponFireType
) 
{
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, FiringModeDefinition);    // FiringModeDefinition
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ProjectileDefinition);    // ProjectileDefinition
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ParticleSystemTemplate);  // ParticleSystemTemplate
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ExplosionDefinition);     // ExplosionDefinition
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishIntOutputVariable(KernelInfo, WeaponFireType);             // Weapon.EWeaponFireType (int)
}

defaultproperties
{
    //Output[0] = FiringModeDefinition (FiringModeDefinition)
    //Output[1] = ProjectileDefinition (ProjectileDefinition)
    //Output[2] = ParticleSystemTemplate (ParticleSystemTemplate)
    //Output[3] = ExplosionDefinition (ExplosionDefinition)
    //Output[4] = WeaponFireType (Int)
}
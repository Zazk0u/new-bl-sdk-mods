//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ExplodeFromWorldBody extends Behavior_Explode; // ZazkBehaviorFramework.Default__Behavior_ExplodeFromWorldBody
// This is designed to be used for FiringModeDefinition.
// WorldBody is used as the SelfObject for a FiringModeDefinition's behaviors.
// This make status effect damage, status effect chance and radius values use the weapon which fired the bullet instead of the player's mainhand weapon which broke on salvador.
// Also has a new features like distance scaling and projectile count scaling.

struct BehaviorExplodeFromFiringModeDefinitionDistanceData
{
    var bool bScalePerDistance;
    var bool bUseClosestInsteadOfFarthest;
    var AttributeInitializationData MinDistanceToStartRampingUp;
    var AttributeInitializationData MaxDistanceToStopRampingUp;
    var AttributeInitializationData MinDistanceScalar;
    var AttributeInitializationData MaxDistanceScalar;

    structdefaultproperties
    {
        MinDistanceToStartRampingUp=(BaseValueConstant=0.000000)
        MaxDistanceToStopRampingUp=(BaseValueConstant=1024.000000)
        MinDistanceScalar=(BaseValueConstant=0.000000)
        MaxDistanceScalar=(BaseValueConstant=1.000000)
    }
};

var bool bDivideDamagePerProjectilePerShot;
var bool bDivideDamageRadiusPerProjectilePerShot;
var bool bDivideStatusEffectDamagePerProjectilePerShot;
var bool bDivideStatusEffectChancePerProjectilePerShot;
var bool bDivideMomentumPerProjectilePerShot;
var BehaviorExplodeFromFiringModeDefinitionDistanceData DamageDistance;
var BehaviorExplodeFromFiringModeDefinitionDistanceData DamageRadiusDistance;
var BehaviorExplodeFromFiringModeDefinitionDistanceData StatusEffectDamageDistance;
var BehaviorExplodeFromFiringModeDefinitionDistanceData StatusEffectChanceDistance;
var BehaviorExplodeFromFiringModeDefinitionDistanceData MomentumDistance;
var protected transient WorldBody _CachedWorldBody;
var protected transient WillowWeapon _CachedOverrideWeapon;
var protected transient float _CachedDistanceSQFromInstigator;
var protected transient float _CachedProjectilePerShotMultiplier;

protected function ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) // WorldBody is used as the SelfObject for a FiringModeDefinition's behaviors.
{
    local Object OverrideContextObject, HitContextObject;
    local ExplosionDefinition ExplosionDefinition;
    local float Damage, DamageRadius, Momentum;

    CacheFields(ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    OverrideContextObject = GetBehaviorContext(OverrideContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    ExplosionDefinition = ExplosionDefinition(Class'Engine.InstanceDataHelper'.static.GetFirstInstanceDataObject(OverrideContextObject, OverrideName, Definition));
    HitContextObject = GetBehaviorContext(HitContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);

    if(ExplosionDefinition == none || _CachedOverrideWeapon == none || _CachedWorldBody == none)
    {
        ResetCachedFields();
        return;
    }

    Damage = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(DamageFormula, _CachedOverrideWeapon);
    Damage *= GetDistanceMultiplierForData(DamageDistance);
    Damage *= GetProjectilePerShotMultiplier(bDivideDamagePerProjectilePerShot);
        
    DamageRadius = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(DamageRadiusFormula, _CachedOverrideWeapon);
    DamageRadius *= GetDistanceMultiplierForData(DamageRadiusDistance);
    DamageRadius *= GetProjectilePerShotMultiplier(bDivideDamageRadiusPerProjectilePerShot);

    Momentum = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(MomentumFormula, _CachedOverrideWeapon);
    Momentum *= GetDistanceMultiplierForData(MomentumDistance);
    Momentum *= GetProjectilePerShotMultiplier(bDivideMomentumPerProjectilePerShot);

    ExplosionDefinition.PlayExplosion(
        ContextObject, 
        DamageRadius, 
        Damage, 
        bDisableRadiusDamageFalloff, 
        Momentum, 
        DamageSource,
        , 
        HitNormal, 
        bReplicate, 
        bNoSound, 
        LocationOffset, 
        IDamageCauser(self),
        bCanDamageFriendlies, 
        bSkipTraceTest, 
        HitContextObject, 
        ((bBarrelSource) ? BarrelSourceTime : -1.0000000), 
        ((bPlantSource) ? PlantSourceTime : -1.0000000)
    );

    ResetCachedFields();
}

function float GetStatusEffectBaseDamage(Object ObjContext) 
{
    local float ReturnStatusEffectDamage;

    ReturnStatusEffectDamage = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(StatusEffectDamage, _CachedOverrideWeapon);
    ReturnStatusEffectDamage *= GetDistanceMultiplierForData(StatusEffectDamageDistance);
    ReturnStatusEffectDamage *= GetProjectilePerShotMultiplier(bDivideStatusEffectDamagePerProjectilePerShot);
    return ReturnStatusEffectDamage;
}

function float GetStatusEffectChanceModifier(Object ObjContext) 
{
    local float ReturnStatusEffectChance;

    ReturnStatusEffectChance = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(StatusEffectChance, _CachedOverrideWeapon);
    ReturnStatusEffectChance *= GetDistanceMultiplierForData(StatusEffectChanceDistance);
    ReturnStatusEffectChance *= GetProjectilePerShotMultiplier(bDivideStatusEffectChancePerProjectilePerShot);
    return ReturnStatusEffectChance;
}

function float GetStatusEffectBaseChanceModifier(Object ObjContext) 
{
    return _CachedOverrideWeapon.GetStatusEffectBaseChanceModifier(_CachedOverrideWeapon);
}

function CacheFields(Object ContextObject, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    SelfActor = Actor(SelfObject);
    _CachedWorldBody = WorldBody(SelfObject);
    _CachedOverrideWeapon = WillowWeapon(OverrideActor);
    if (_CachedWorldBody != none && _CachedWorldBody.Instigator != none) 
    {
        _CachedDistanceSQFromInstigator = VSizeSq(_CachedWorldBody.Location - _CachedWorldBody.Instigator.GetWorldBodyLocation());
    }
    if (_CachedOverrideWeapon != none) 
    {
        _CachedProjectilePerShotMultiplier = 1.000000;
        if (_CachedOverrideWeapon.ProjectilesPerShot > 1) 
        {
            _CachedProjectilePerShotMultiplier = 1.000000 / FMax(1, _CachedOverrideWeapon.ProjectilesPerShot);
        }
    }
}

function ResetCachedFields() 
{
    SelfActor = none;
    _CachedWorldBody = none;
    _CachedOverrideWeapon = none;
    _CachedDistanceSQFromInstigator = 0;
    _CachedProjectilePerShotMultiplier = 0;
}

function float GetDistanceMultiplierForData(out BehaviorExplodeFromFiringModeDefinitionDistanceData Data) 
{
    local float DistanceSQ, MinDistanceSQ, MaxDistanceSQ, DistanceScaler, MinDistanceScalar, MaxDistanceScalar;

    if (!Data.bScalePerDistance || _CachedWorldBody.Instigator == none) 
    {
        return 1.000000;
    }

    MinDistanceSQ = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(Data.MinDistanceToStartRampingUp, _CachedOverrideWeapon);
    MinDistanceSQ *= MinDistanceSQ;
    MinDistanceScalar = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(Data.MinDistanceScalar, _CachedOverrideWeapon);

    MaxDistanceSQ = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(Data.MaxDistanceToStopRampingUp, _CachedOverrideWeapon);
    MaxDistanceSQ *= MaxDistanceSQ;
    MaxDistanceScalar = Class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(Data.MaxDistanceScalar, _CachedOverrideWeapon);

    DistanceSQ = _CachedDistanceSQFromInstigator;
    DistanceSQ = FMax(DistanceSQ - FMin(MinDistanceSQ, MaxDistanceSQ), 0); // This cause damage to start ramping up at the min distance.

    if (Data.bUseClosestInsteadOfFarthest) 
    {
        DistanceScaler = MaxDistanceScalar * (1 - (DistanceSQ / MaxDistanceSQ));
    }
    else 
    {
        DistanceScaler = MaxDistanceScalar * (DistanceSQ / MaxDistanceSQ);
        DistanceScaler += MinDistanceScalar; // Prevent damage from instantly ramping up past the minimum distance.
    }

    DistanceScaler = FClamp(DistanceScaler, MinDistanceScalar, MaxDistanceScalar);
    return DistanceScaler;
}

function float GetProjectilePerShotMultiplier(bool bDividePerProjectilePerShot) 
{
    return bDividePerProjectilePerShot ? _CachedProjectilePerShotMultiplier : 1.000000;
}

defaultproperties
{
    bDivideDamagePerProjectilePerShot=true;
}
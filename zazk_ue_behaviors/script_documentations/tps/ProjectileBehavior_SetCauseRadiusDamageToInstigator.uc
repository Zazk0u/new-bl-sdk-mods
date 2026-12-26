//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class ProjectileBehavior_SetCauseRadiusDamageToInstigator extends BehaviorBase; // ZazkBehaviorFramework.Default__ProjectileBehavior_SetCauseRadiusDamageToInstigator

var bool bCauseRadiusDamageToInstigator;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowProjectile Projectile;

    Projectile = WillowProjectile(ContextObject);
    if (Projectile != none) 
    {
        Projectile.bCauseRadiusDamageToInstigator = bCauseRadiusDamageToInstigator;
    }
}
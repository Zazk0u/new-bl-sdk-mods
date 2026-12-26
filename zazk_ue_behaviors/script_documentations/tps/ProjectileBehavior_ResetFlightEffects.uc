//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class ProjectileBehavior_ResetFlightEffects extends BehaviorBase; // ZazkBehaviorFramework.Default__ProjectileBehavior_ResetFlightEffects

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowProjectile Projectile;

    Projectile = WillowProjectile(ContextObject);
    if (Projectile != none) 
    {
        if (Projectile.ProjEffects != none) 
        {
            Projectile.ProjEffects.KillParticlesForced();
            Projectile.ProjEffects.DeactivateSystem();
        }
        Projectile.SpawnFlightEffects();
    }
}
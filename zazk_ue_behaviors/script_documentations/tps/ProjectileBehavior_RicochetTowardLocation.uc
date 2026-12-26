//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class ProjectileBehavior_RicochetTowardLocation extends BehaviorBase; // ZazkBehaviorFramework.Default__ProjectileBehavior_RicochetTowardLocation

var Vector Location;
var bool bResetFlightEffects;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowProjectile Projectile;
    local Vector Direction;

    Projectile = WillowProjectile(ContextObject);
    if (Projectile == none) 
    {
        return;
    }

    Direction = Normal(Location - Projectile.Location);
    Projectile.Init(Direction);
    if (bResetFlightEffects) 
    {
        if (Projectile.ProjEffects != none) 
        {
            Projectile.ProjEffects.KillParticlesForced();
            Projectile.ProjEffects.DeactivateSystem();
        }
        Projectile.SpawnFlightEffects();
    }
}


defaultproperties
{
    bResetFlightEffects=true
}
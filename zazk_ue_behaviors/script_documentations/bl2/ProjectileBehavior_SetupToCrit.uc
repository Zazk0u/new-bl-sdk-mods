//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class ProjectileBehavior_SetupToCrit extends BehaviorBase; // ZazkBehaviorFramework.Default__ProjectileBehavior_SetupToCrit

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowProjectile Projectile;

    Projectile = WillowProjectile(ContextObject);
    if (Projectile != none) 
    {
        Projectile.bCollideComplex = true;
        Projectile.bTraceIgnoreRigidBodyForPawns = false;
    } 
}

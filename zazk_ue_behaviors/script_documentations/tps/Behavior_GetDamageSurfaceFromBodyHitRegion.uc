//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetDamageSurfaceFromBodyHitRegion extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetDamageSurfaceFromBodyHitRegion

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local int DamageSurface;
    local BodyHitRegionDefinition BodyHitRegion;

    BodyHitRegion = BodyHitRegionDefinition(ContextObject);
    if (BodyHitRegion != none) 
    {
        switch (BodyHitRegion.GetDamageSurfaceType())
        {
            case WillowGame.WillowPhysicalMaterialProperty.EDamageSurfaceType.DMGSURFACE_Generic:
                DamageSurface = 0;
                break;

            case WillowGame.WillowPhysicalMaterialProperty.EDamageSurfaceType.DMGSURFACE_Flesh:
                DamageSurface = 1;
                break;

            case WillowGame.WillowPhysicalMaterialProperty.EDamageSurfaceType.DMGSURFACE_Armor:
                DamageSurface = 2;
                break;

            case WillowGame.WillowPhysicalMaterialProperty.EDamageSurfaceType.DMGSURFACE_Shield:
                DamageSurface = 3;
                break;
        
            default:
                break;
        }
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, DamageSurface);
}

defaultproperties
{
    //Output[0] = DamageSurface (Int)
}
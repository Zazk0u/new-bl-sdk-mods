//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class PlayerBehavior_ThrowGrenadeProjectile extends BehaviorBase; // ZazkBehaviorFramework.Default__PlayerBehavior_ThrowGrenadeProjectile

var AttributeInitializationData bConsumeResource;
var bool bSpawnFromLeftHand;
var bool bNoVelocity;
var bool bSaveProjectileReference;
var BehaviorContextData InstanceDataContext;
var name SavedReferenceName;
var bool bIsFromGrenadeThrowAnimation;
var bool bNotifyGrenadeProjectileThrowSkillsEvent;
var name GrenadeProjectileThrowSkillsEventName;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IPlayerBehavior ContextInterface;
    local Object SaveReferenceContext;
    local IInstanceData InstanceDataInterface;
    local InstanceDataUnion SavedProjectileData, IsFromGrenadeThrowAnimationData;
    local WillowProjectile GrenadeProjectile;
    local bool ShouldConsumeResource;

    ContextInterface = ContextObject.QueryInterface(Class'WillowGame.IPlayerBehavior');
    if(ContextInterface == none)
    {
        return;
    }

    ShouldConsumeResource = bool(class'Engine.AttributeInitializationDefinition'.static.EvaluateInitializationData(bConsumeResource, ContextObject));
    GrenadeProjectile = ContextInterface.Behavior_SpawnCurrentProjectile(none, bSpawnFromLeftHand, ShouldConsumeResource, bNoVelocity, true);
    if(GrenadeProjectile != none)
    {
        IsFromGrenadeThrowAnimationData.Name = class'ZazkBehaviorFramework.BehaviorUtils'.static.GetIsFromGrenadeThrowAnimationName();
        IsFromGrenadeThrowAnimationData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Bool;
        IsFromGrenadeThrowAnimationData.Bool = bIsFromGrenadeThrowAnimation;
        GrenadeProjectile.SetInstanceData(IsFromGrenadeThrowAnimationData, true);

        if(bSaveProjectileReference)
        {
            SaveReferenceContext = GetBehaviorContext(InstanceDataContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            if (SaveReferenceContext != none) 
            {
                InstanceDataInterface = SaveReferenceContext.QueryInterface(class'Engine.IInstanceData');
                if(InstanceDataInterface != none)
                {
                    SavedProjectileData.Name = SavedReferenceName;
                    SavedProjectileData.Type = Engine.IInstanceData.EInstanceDataType.IDT_Actor;
                    SavedProjectileData.Object = GrenadeProjectile;
                    InstanceDataInterface.SetInstanceData(SavedProjectileData, true);
                }
            }
        }

        if (bNotifyGrenadeProjectileThrowSkillsEvent) 
        {
            class'ZazkBehaviorFramework.BehaviorEventUtils'.static.NotifyGrenadeProjectileThrowSkillsEvent(ContextObject, GrenadeProjectileThrowSkillsEventName, GrenadeProjectile, bIsFromGrenadeThrowAnimation);
        }
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, GrenadeProjectile);
}

defaultproperties
{
    bConsumeResource=(BaseValueConstant=1.000000)
    bSpawnFromLeftHand=true
    bNotifyGrenadeProjectileThrowSkillsEvent=true
    GrenadeProjectileThrowSkillsEventName='CE_OnGrenadeProjectileThrow'
    //Output[0] = Spawned Grenade (WillowProjectile)
}
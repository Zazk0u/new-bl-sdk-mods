//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_FreezeAIPawn extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_FreezeAIPawn

enum EFreezeMode 
{
    FT_Freeze,
    FT_Unfreeze
};

var EFreezeMode FreezeMode;
var bool bIsInfiniteDuration;
var bool bStopAnySpecialMoveOnFreeze;
var AttributeInitializationData Duration;
var BehaviorContextData DurationValueContext;
var AttributeInitializationData FallSpeed;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local AIFreezeManager TheAIFreezeManager;
    local IBodyPawn BodyPawnInterface;
    local WillowAIPawn AIPawn;
    local Object DurationValueContextObject;
    local AIFreezeManager.FreezeData FreezeData;

    TheAIFreezeManager = class'ZazkBehaviorFramework.AIFreezeManager'.static.GetAIFreezeManager();
    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface == none || TheAIFreezeManager == none)
    {
        return;
    }

    AIPawn = BodyPawnInterface.GetAWillowAIPawn();
    if (AIPawn == none) 
    {
        return;
    }
    
    if (FreezeMode == FT_Freeze) 
    {
        DurationValueContextObject = GetBehaviorContext(DurationValueContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        FreezeData.FrozenAIPawn = AIPawn;
        FreezeData.Duration = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(Duration, DurationValueContextObject);
        FreezeData.FallSpeed = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(FallSpeed, AIPawn);
        FreezeData.bIsInfiniteDuration = bIsInfiniteDuration;
        FreezeData.bStopAnySpecialMoveOnFreeze = bStopAnySpecialMoveOnFreeze;
        TheAIFreezeManager.RegisterAIPawn(FreezeData); 
    }
    else if (FreezeMode == FT_Unfreeze) 
    {
        TheAIFreezeManager.UnregisterAIPawn(AIPawn); 
    }
}

defaultproperties
{
    FreezeMode=FT_Freeze
    bIsInfiniteDuration=true
    bStopAnySpecialMoveOnFreeze=false
    FallSpeed=(BaseValueConstant=-1000.000000)
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class AIFreezeManager extends Actor;

struct FreezeData 
{
    var WillowAIPawn FrozenAIPawn;
    var float Duration;
    var bool bIsInfiniteDuration;
    var bool bStopAnySpecialMoveOnFreeze;
    var bool bCancelPhaselockLift;
    var float FallSpeed;
    
    structdefaultproperties
    {
        FrozenAIPawn=none
        Duration=0.000000
        bIsInfiniteDuration=true
        bStopAnySpecialMoveOnFreeze=false
        bCancelPhaselockLift=false
        FallSpeed=-1000.000000
    }
};

var array<FreezeData> AllFreezeDatas;

static function AIFreezeManager GetAIFreezeManager()
{
    local WorldInfo TheWorldInfo;
    local AIFreezeManager TheAIFreezeManager;

    TheWorldInfo = class'Engine.Engine'.static.GetCurrentWorldInfo();
    if (TheWorldInfo != none) 
    {
        foreach TheWorldInfo.AllActors(class'ZazkBehaviorFramework.AIFreezeManager', TheAIFreezeManager)
        {
            return TheAIFreezeManager;
        }
        TheAIFreezeManager = AIFreezeManager(TheWorldInfo.SpawnForMap(class'ZazkBehaviorFramework.AIFreezeManager'));
    }
    return TheAIFreezeManager;
}


function RegisterAIPawn(out FreezeData FreezeData) 
{
    if (!IsAIPawnFrozen(FreezeData.FrozenAIPawn)) 
    {
        _FreezeAIPawn(FreezeData);
        AllFreezeDatas.AddItem(FreezeData);
    }
}


function bool IsAIPawnFrozen(WillowAIPawn AIPawn) 
{
    return AIPawn != none && AllFreezeDatas.Find('FrozenAIPawn', AIPawn) != -1;
}


function UnregisterAIPawn(WillowAIPawn AIPawn) 
{
    local int Index;

    if (AIPawn != none)
    {
        Index = AllFreezeDatas.Find('FrozenAIPawn', AIPawn);
        if (Index != -1) 
        {
            _UnfreezeAIPawn(AllFreezeDatas[Index]);
            AllFreezeDatas.Remove(Index, 1);
        }
    }
}


event Tick(float DeltaTime)
{
    local int Index;
    local FreezeData FreezeData;

    for (index = AllFreezeDatas.Length - 1; Index >= 0; Index--)
    {
        FreezeData = AllFreezeDatas[Index];
        if (FreezeData.FrozenAIPawn == none || FreezeData.FrozenAIPawn.IsDead() || (!FreezeData.bIsInfiniteDuration && FreezeData.Duration <= 0)) 
        {
            if (FreezeData.FrozenAIPawn != none) 
            {
                _UnfreezeAIPawn(FreezeData);
            }
            AllFreezeDatas.Remove(Index, 1);
        }
        else 
        {
            FreezeData.Duration -= DeltaTime;
            _UpdateFrozenAIPawn(FreezeData, DeltaTime);
            // FreezeData is copied so need to reassign it after setting its fields.
            AllFreezeDatas[Index] = FreezeData;
        }
    }
}


protected function _FreezeAIPawn(out FreezeData FreezeData) 
{
    local WillowAIPawn AIPawn;
    local WillowAIComponent WillowAIComponent;
    local SpecialMoveComponent SpecialMoveComponent;

    //_HandlePhaselockLiftCancel(FreezeData);

    AIPawn = FreezeData.FrozenAIPawn;
    WillowAIComponent = WillowAIComponent(AIPawn.MyWillowMind.AIComponent);
    if (WillowAIComponent != none) 
    {
        WillowAIComponent.Hold('ZazkBehaviorFramework.AIFreezeManager', self);
        WillowAIComponent.HoldTarget('ZazkBehaviorFramework.AIFreezeManager', self);
        WillowAIComponent.HoldMovement('ZazkBehaviorFramework.AIFreezeManager', self);
        WillowAIComponent.HoldHeadLook('ZazkBehaviorFramework.AIFreezeManager', self);
        //WillowAIComponent.HoldPhaseLock('ZazkBehaviorFramework.AIFreezeManager', self);
    }

    if (FreezeData.bStopAnySpecialMoveOnFreeze) 
    {
        SpecialMoveComponent = AIPawn.GetSMComponent();
        if (SpecialMoveComponent != none)
        {
            SpecialMoveComponent.StopAny();
        }
    }

    _OnFrozen(FreezeData);
}


protected function _UnfreezeAIPawn(out FreezeData FreezeData)
{
    local WillowAIPawn AIPawn;
    local WillowAIComponent WillowAIComponent;

    AIPawn = FreezeData.FrozenAIPawn;
    if (AIPawn.Mesh != none) 
    {
        AIPawn.Mesh.bPauseAnims = false;
        AIPawn.Mesh.bNoSkeletonUpdate = false;
    }

    WillowAIComponent = WillowAIComponent(AIPawn.MyWillowMind.AIComponent);
    if (WillowAIComponent != none) 
    {
        WillowAIComponent.Release('ZazkBehaviorFramework.AIFreezeManager', self);
        WillowAIComponent.ReleaseTarget('ZazkBehaviorFramework.AIFreezeManager', self);
        WillowAIComponent.ReleaseMovement('ZazkBehaviorFramework.AIFreezeManager', self);
        WillowAIComponent.ReleaseHeadLook('ZazkBehaviorFramework.AIFreezeManager', self);
        //WillowAIComponent.ReleasePhaseLock('ZazkBehaviorFramework.AIFreezeManager', self);
    }

    _OnUnfrozen(FreezeData);
}


protected function _UpdateFrozenAIPawn(out FreezeData FreezeData, float DeltaTime) 
{
    local WillowAIPawn AIPawn;

    AIPawn.Velocity.Z = FreezeData.FallSpeed;
    // Not sure if those fields can change during gameplay so i'm putting them here instead of _FreezeAIPawn.
    if (AIPawn.Mesh != none) 
    {
        AIPawn.Mesh.bPauseAnims = true;
        AIPawn.Mesh.bNoSkeletonUpdate = true;
    }
}


protected function _HandlePhaselockLiftCancel(out FreezeData FreezeData) 
{
    local WorldInfo TheWorldInfo;
    local WillowPlayerPawn WillowPlayerPawn;
    local LiftActionSkill LiftActionSkill;

    if (!FreezeData.bCancelPhaselockLift) 
    {
        return;
    }
    
    TheWorldInfo = class'Engine.Engine'.static.GetCurrentWorldInfo();
    if (TheWorldInfo != none) 
    {
        foreach TheWorldInfo.AllActors(class'WillowGame.WillowPlayerPawn', WillowPlayerPawn)
        {
            LiftActionSkill = LiftActionSkill(WillowPlayerPawn.MyActionSkill);
            if (LiftActionSkill != none && LiftActionSkill.LiftedPawn == FreezeData.FrozenAIPawn) 
            {
                LiftActionSkill.OnActionSkillEnded();
            }
        }
    }
}


protected function _OnFrozen(out FreezeData FreezeData);


protected function _OnUnfrozen(out FreezeData FreezeData);


defaultproperties
{
    TickGroup=TG_DuringAsyncWork
}
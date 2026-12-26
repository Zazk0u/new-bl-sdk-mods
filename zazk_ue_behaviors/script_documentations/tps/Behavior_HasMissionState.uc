//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_HasMissionState extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_HasMissionState

struct BehaviorMissionStateSelectionData
{
    var bool bNotStarted;
    var bool bActive;
    var bool bReadyToTurnIn;
    var bool bComplete;
    var bool bFailed;

    structdefaultproperties
    {
        bNotStarted=false
        bActive=false
        bReadyToTurnIn=false
        bComplete=false
        bFailed=false
    }
};

struct BehaviorMissionObjectiveStateSelectionData
{
    var bool bNotStarted;
    var bool bActive;
    var bool bComplete;

    structdefaultproperties
    {
        bNotStarted=false
        bActive=false
        bComplete=false
    }
};

var MissionDefinition LinkedMission;
var BehaviorMissionStateSelectionData MissionStatesToLinkTo;

var MissionObjectiveDefinition LinkedObjective;
var BehaviorMissionObjectiveStateSelectionData ObjectiveStatesToLinkTo;

var array<BehaviorBase> AllBehaviorsIfHasMissionState;
var array<BehaviorBase> AllBehaviorsIfDoesntHaveMissionState;

// var array<MissionObjectiveSetDefinition> ObjectiveSetRestrictions; // TODO, check MissionTracker's GetActivePrimaryObjectiveSet/GetActiveSubObjectiveSets, WillowPlayerController's SetPlayersMissionProgressToWorldsMissionProgress

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    if (HasMissionState() && HasObjectiveState()) 
    {
        RunBehaviors(AllBehaviorsIfHasMissionState, ContextObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        RunBehaviors(AllBehaviorsIfDoesntHaveMissionState, ContextObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

function bool HasMissionState() 
{
    local WillowPlayerController WPC;

    if (LinkedMission == none) 
    {
        return true;
    }

    WPC = WillowPlayerController(Class'Engine.Engine'.static.GetCurrentWorldInfo().GetALocalPlayerController());
    if (MissionStatesToLinkTo.bActive) 
    {
        return WPC.GetPlayersMissionStatus(LinkedMission) == WillowGame.IMission.EMissionStatus.MS_Active;
    }
    if (MissionStatesToLinkTo.bComplete) 
    {
        return WPC.GetPlayersMissionStatus(LinkedMission) == WillowGame.IMission.EMissionStatus.MS_Complete;
    }
    if (MissionStatesToLinkTo.bFailed) 
    {
        return WPC.GetPlayersMissionStatus(LinkedMission) == WillowGame.IMission.EMissionStatus.MS_Failed;
    }
    if (MissionStatesToLinkTo.bNotStarted) 
    {
        return WPC.GetPlayersMissionStatus(LinkedMission) == WillowGame.IMission.EMissionStatus.MS_NotStarted;
    }
    if (MissionStatesToLinkTo.bReadyToTurnIn) 
    {
        return WPC.GetPlayersMissionStatus(LinkedMission) == WillowGame.IMission.EMissionStatus.MS_ReadyToTurnIn;
    }
    return false;
}

function bool HasObjectiveState() 
{
    local WillowPlayerController WPC;

    if (LinkedObjective == none) 
    {
        return true;
    }

    WPC = WillowPlayerController(Class'Engine.Engine'.static.GetCurrentWorldInfo().GetALocalPlayerController());
    if (ObjectiveStatesToLinkTo.bActive) 
    {
        return WPC.IsMissionObjectiveActiveLocal(LinkedObjective);
    }
    if (ObjectiveStatesToLinkTo.bComplete) 
    {
        return WPC.IsMissionObjectiveCompleteLocal(LinkedObjective);
    }
    if (ObjectiveStatesToLinkTo.bNotStarted) 
    {
        return true;
    }
    return false;
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Has Mission State")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Doesn't Have Mission State")
}
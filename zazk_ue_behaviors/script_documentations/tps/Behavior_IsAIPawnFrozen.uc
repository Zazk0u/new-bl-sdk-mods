//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_IsAIPawnFrozen extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_IsAIPawnFrozen

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local AIFreezeManager TheAIFreezeManager;
    local IBodyPawn BodyPawnInterface;
    local WillowAIPawn AIPawn;
    local bool IsAIPawnFrozen;

    TheAIFreezeManager = class'ZazkBehaviorFramework.AIFreezeManager'.static.GetAIFreezeManager();
    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface != none && TheAIFreezeManager != none)
    {
        AIPawn = BodyPawnInterface.GetAWillowAIPawn();
        if (AIPawn != none) 
        {
            IsAIPawnFrozen = TheAIFreezeManager.IsAIPawnFrozen(AIPawn);
        }
    }

    if (IsAIPawnFrozen) 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="AIPawn is Frozen")
    //OutputLinks[1]=(LinkId=1,LinkDesc="AIPawn is Not Frozen")
}
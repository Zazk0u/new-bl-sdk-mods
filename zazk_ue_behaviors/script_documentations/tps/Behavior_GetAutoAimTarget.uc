//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetAutoAimTarget extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetAutoAimTarget

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    local WillowPlayerController PlayerController;
    local ITargetable AutoAimTargetInterface;
    local Actor AutoAimTarget;

    PlayerController = WillowPlayerController(ContextObject);
    if (PlayerController == none && WillowPlayerPawn(ContextObject) != none) 
    {
        PlayerController = WillowPlayerController(WillowPlayerPawn(ContextObject).Controller);
    }

    if (PlayerController != none && PlayerController.AutoAimStrategy != none) 
    {
        AutoAimTargetInterface = PlayerController.AutoAimStrategy.GetPreferredTarget(PlayerController,, true);
        if (AutoAimTargetInterface != none) 
        {
            AutoAimTarget = AutoAimTargetInterface.GetTargetableActor();
        }
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, AutoAimTarget);
}

defaultproperties
{
    //Output[0] = AutoAimTarget (Actor)
}
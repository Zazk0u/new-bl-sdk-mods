//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ForceSave extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ForceSave

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowPlayerController WillowPlayerController;

    WillowPlayerController = WillowPlayerController(ContextObject);
    if(WillowPlayerController != none)
    {
        if(WillowPlayerController.CanSaveGame())
        {
            WillowPlayerController.SaveGame();
        }
    }
}

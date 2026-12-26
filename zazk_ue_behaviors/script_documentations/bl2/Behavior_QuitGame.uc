//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_QuitGame extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_QuitGame

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPlayerController WPC;

    WPC = WillowPlayerController(class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(ContextObject));
    if (WPC == none) 
    {
        WPC = class'ZazkBehaviorFramework.BehaviorUtils'.static.GetWillowPlayerController();
    }

    WPC.ConsoleCommand("quit");
}

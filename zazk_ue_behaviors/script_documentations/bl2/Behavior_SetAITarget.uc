//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_SetAITarget extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_SetAITarget

var BehaviorContextData TargetContext;
var bool bSetAsScriptedTarget; // Make the ai not switch target until it's destroyed.

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local IBodyPawn BodyPawnInterface;
    local WillowAIPawn AIPawn;
    local Actor Target;

    BodyPawnInterface = ContextObject.QueryInterface(Class'WillowGame.IBodyPawn');
    if(BodyPawnInterface == none)
    {
        return;
    }

    AIPawn = BodyPawnInterface.GetAWillowAIPawn();
    if (AIPawn != none && AIPawn.MyWillowMind != none && AIPawn.MyWillowMind.AIComponent != None)
    {
        Target = Actor(GetBehaviorContext(TargetContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData));
        if (bSetAsScriptedTarget) 
        {
            AIPawn.MyWillowMind.AIComponent.SetScriptedTarget(Target);
        }
        else 
        {
            AIPawn.MyWillowMind.AIComponent.SetTarget(Target);
        }
    } 
}

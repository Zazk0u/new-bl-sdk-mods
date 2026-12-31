//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_AttachedActorList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_AttachedActorList

var class<Actor> ActorClass;
var Actor ExludedActor;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Actor ActorContext, IteratedActor;
    local ObjectListIterationBehaviorData IterationData;

    ActorContext = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveActorNotController(ContextObject);
    if (ActorContext == none) 
    {
        return;
    }

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach ActorContext.Attached(IteratedActor)
    {
        if (IteratedActor != none && ClassIsChildOf(IteratedActor.Class, ActorClass) && IteratedActor != ExludedActor) 
        {
            IterationData.IteratedObject = IteratedActor;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }
}

defaultproperties
{
    ActorClass=Class'Engine.Actor'
    IterationBPDEventName='ME_OnBehaviorAttachedActorListIteration'
}
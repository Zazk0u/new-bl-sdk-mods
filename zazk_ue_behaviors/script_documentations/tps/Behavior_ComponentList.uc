//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ComponentList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ComponentList

var class<ActorComponent> ComponentClass;
var ActorComponent ExludedComponent;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Actor ActorContext;
    local ActorComponent IteratedComponent;
    local ObjectListIterationBehaviorData IterationData;

    ActorContext = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveActorNotController(ContextObject);
    if(ActorContext == none)
    {
        return;
    }

    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach ActorContext.ComponentList(ComponentClass, IteratedComponent)
    {
        if (IteratedComponent != ExludedComponent) 
        {
            IterationData.IteratedObject = IteratedComponent;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }
}

defaultproperties
{
    ComponentClass=class'Engine.ActorComponent'
    IterationBPDEventName='CE_OnBehaviorComponentListIteration'
}
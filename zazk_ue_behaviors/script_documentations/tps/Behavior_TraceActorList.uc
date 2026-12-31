//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_TraceActorList extends BehaviorTraceBase; // ZazkBehaviorFramework.Default__Behavior_TraceActorList

var array<BehaviorListIterationCondition> AllConditions;
var bool bCallIterationBPDEvent;
var name IterationBPDEventName;
var class<Actor> ActorClass;
var Actor ExludedActor;
var TraceActorListIterationBehavior _CachedTraceActorListIterationBehavior;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local TraceActorListIterationBehaviorData TraceIterationData;
    local IWorldBody WorldBodyInterface;
    local Actor TraceActor, OutActor;
    local TraceHitInfo HitObjectInfo;
    local Vector HitLocation, HitNormal, TrueTraceStart, TrueTraceEnd;
    local bool HitSomething;
    local Material HitMaterial;
    local PhysicalMaterial HitPhysicalMaterial;
    local array<Actor> ActorFilter;

    WorldBodyInterface = ContextObject.QueryInterface(class'Engine.IWorldBody');
    TraceActor = GetTraceActor(ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);

    if(WorldBodyInterface == none || TraceActor == none)
    { 
        ActivateBehaviorOutputLink(KernelInfo, HitSomething);
        return;
    }

    if (_CachedTraceActorListIterationBehavior == none) 
    {
        _CachedTraceActorListIterationBehavior = new (Outer) class'ZazkBehaviorFramework.TraceActorListIterationBehavior';
    }

    _CachedTraceActorListIterationBehavior.AllConditions = AllConditions;
    _CachedTraceActorListIterationBehavior.IterationBPDEventName = IterationBPDEventName;
    _CachedTraceActorListIterationBehavior.bCallIterationBPDEvent = bCallIterationBPDEvent;

    CalculateTrueTraceLocations(WorldBodyInterface, TraceActor, TrueTraceStart, TrueTraceEnd);
    TraceIterationData = new class'ZazkBehaviorFramework.TraceActorListIterationBehaviorData';
    foreach TraceActor.TraceActors(ActorClass, OutActor, HitLocation, HitNormal, TrueTraceEnd, TrueTraceStart, TraceExtent, HitObjectInfo, TraceFlag())
    {
        if (OutActor != ExludedActor && ActorFilter.Find(OutActor) == -1) 
        {
            ActorFilter.AddItem(OutActor);
            HitSomething = true;
            if (bDoDebugTrace) 
            {
                class'ZazkBehaviorFramework.BehaviorUtils'.static.DrawDebugTrace(TrueTraceStart, TrueTraceEnd, HitLocation, HitNormal, HitObjectInfo, TraceExtent, HitSomething, DebugTraceDuration);
                class'ZazkBehaviorFramework.BehaviorUtils'.static.PrintDebugTraceInfo(TraceActor, OutActor, HitObjectInfo, self);
            }
            
            TraceIterationData.IteratedObject = OutActor;
            TraceIterationData.HitLocation = HitLocation;
            TraceIterationData.HitNormal = HitNormal;
            TraceIterationData.HitComponent = HitObjectInfo.HitComponent;
            TraceIterationData.HitMaterial = HitObjectInfo.Material;
            TraceIterationData.HitPhysMat = HitObjectInfo.PhysMaterial;
            TraceIterationData.BoneIndex = GetBoneIndex(OutActor, HitObjectInfo);
            _CachedTraceActorListIterationBehavior.ApplyOnIteratedObject(KernelInfo, TraceIterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }

    ActivateBehaviorOutputLink(KernelInfo, HitSomething);
}

defaultproperties
{
    ActorClass=Class'Engine.Actor'
    IterationBPDEventName='ME_OnBehaviorTraceActorListIteration'
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Hit Actor")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Hit Nothing")
}
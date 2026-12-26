//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ActorList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ActorList

enum EActorListType
{
    // Actors with bHidden = False.
    ALT_VisibleActors,
    // Actors with bHidden = False and can take damage.
    ALT_VisibleDamageableActors,
    // Actors with bCollideWorld = True.
    ALT_VisibleCollidingActors,
    // Actors which CylinderComponent physically collide with you.
    ALT_OverlappingActors,
    // Actors that have a CylinderComponent set to COLLIDE_TouchAll to do on touch logic.
    ALT_TouchingActors,
    // Prefer ALT_VisibleActors/ALT_VisibleDamageableActors/ALT_VisibleCollidingActors unless you need to do logic on invisible actors.
    ALT_AllActorsWithinDistance,
    // Only use this if you know what you're doing, output all actors without any restrictions.
    ALT_AllActors,
};

var EActorListType ListType;
// Iterate trought all actors of this class.
var class<Actor> ActorClass;
var BehaviorContextData SearchRadiusContext;
var AttributeInitializationData SearchRadius;
// If zero, the context's location is used instead.
var Vector SearchLocation;
// Check the iterated actor's allegiance toward the context.
var BehaviorUtils.EOpinionType RequiredAllegiance; // ZazkBehaviorFramework.BehaviorUtils.EOpinionType
// The actor that do the trace.
var BehaviorContextData TraceContext;
// If False, trace an invisible line which check for a collision (ie: hitting a wall) between the iterated actor's location and SearchLocation.
// The actor won't be outputed or have behaviors applied if a collision happened.
var bool bSkipTraceTest;
var bool bComplexCollision;
var bool bIgnoreHidden;
var bool bTraceActors;
var Vector TraceExtent;
// This actor is excluded from Iterations.
var Actor ExludedActor;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Vector NewSearchLocation;
    local IWorldBody WorldBodyInterface;
    local Actor TraceContextObject, IteratedActor;
    local ObjectListIterationBehaviorData IterationData;
    local Object SearchRadiusContextObject;
    local float SearchRadiusValue;

    WorldBodyInterface = ContextObject.QueryInterface(class'Engine.IWorldBody');
    TraceContextObject = Actor(GetBehaviorContext(TraceContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData));
    TraceContextObject = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveActorNotController(TraceContextObject);

    if(TraceContextObject == none || WorldBodyInterface == none)
    {
        return;
    }

    if(IsZero(SearchLocation))
    {
        NewSearchLocation = WorldBodyInterface.GetWorldBodyLocation();        
    }
    else
    {
        NewSearchLocation = SearchLocation;
    }

    SearchRadiusContextObject = GetBehaviorContext(SearchRadiusContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    SearchRadiusValue = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(SearchRadius, SearchRadiusContextObject);
    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    
    if (ListType == ALT_VisibleActors) 
    {
        foreach TraceContextObject.VisibleActors(ActorClass, IteratedActor, SearchRadiusValue, NewSearchLocation)
        {
            if (
                IteratedActor != ExludedActor
                && class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllegianceWithOpinitionType(IteratedActor, TraceContextObject, RequiredAllegiance)
                && (bSkipTraceTest || TraceContextObject.FastTrace(IteratedActor.GetWorldBodyLocation(), NewSearchLocation, TraceExtent, bComplexCollision)) 
            )
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            } 
        }  
    }
    else if (ListType == ALT_VisibleDamageableActors) 
    {
        foreach TraceContextObject.VisibleDamageableActors(ActorClass, IteratedActor, SearchRadiusValue, NewSearchLocation, bIgnoreHidden, TraceExtent, bTraceActors,,, bSkipTraceTest)
        {
            if (
                IteratedActor != ExludedActor 
                && class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllegianceWithOpinitionType(IteratedActor, TraceContextObject, RequiredAllegiance)
            ) 
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        }  
    }
    else if (ListType == ALT_VisibleCollidingActors) 
    {
        foreach TraceContextObject.VisibleCollidingActors(ActorClass, IteratedActor, SearchRadiusValue, NewSearchLocation, bIgnoreHidden, TraceExtent, bTraceActors,,, bSkipTraceTest)
        {
            if (
                IteratedActor != ExludedActor 
                && class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllegianceWithOpinitionType(IteratedActor, TraceContextObject, RequiredAllegiance)
            ) 
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }             
        } 
    }
    else if (ListType == ALT_OverlappingActors) 
    {
        foreach TraceContextObject.OverlappingActors(ActorClass, IteratedActor, SearchRadiusValue, NewSearchLocation, bIgnoreHidden)
        {
            if (
                IteratedActor != ExludedActor 
                && class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllegianceWithOpinitionType(IteratedActor, TraceContextObject, RequiredAllegiance)
            ) 
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }        
        } 
    }
    else if (ListType == ALT_TouchingActors) 
    {
        foreach TraceContextObject.TouchingActors(ActorClass, IteratedActor)
        {
            if (
                IteratedActor != ExludedActor
                && class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllegianceWithOpinitionType(IteratedActor, TraceContextObject, RequiredAllegiance)
            ) 
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }         
        } 
    }
    else if (ListType == ALT_AllActorsWithinDistance) 
    {
        foreach TraceContextObject.AllActors(ActorClass, IteratedActor)
        {
            if (
                !IteratedActor.bDeleteMe
                && !IteratedActor.IsPendingKill()
                && !IsZero(IteratedActor.Location)
                && (!IteratedActor.bHidden || bIgnoreHidden)
                && IteratedActor != TraceContextObject
                && IteratedActor != ExludedActor
                && class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllegianceWithOpinitionType(IteratedActor, TraceContextObject, RequiredAllegiance)
                && VSize(NewSearchLocation - IteratedActor.Location) <= SearchRadiusValue
                && (bSkipTraceTest || TraceContextObject.FastTrace(IteratedActor.Location, NewSearchLocation, TraceExtent, bComplexCollision))
            ) 
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        } 
    }
    else if (ListType == ALT_AllActors)
    {
        foreach TraceContextObject.AllActors(ActorClass, IteratedActor)
        {
            if (IteratedActor != TraceContextObject && IteratedActor != ExludedActor) 
            {
                IterationData.IteratedObject = IteratedActor;
                ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
            }
        } 
    }
}

defaultproperties
{
    ListType=ALT_VisibleDamageableActors
    ActorClass=Class'Engine.Pawn'
    SearchRadius=(BaseValueConstant=512.000000)
    RequiredAllegiance=OPINION_Any
    IterationBPDEventName='CE_OnBehaviorActorListIteration'
}
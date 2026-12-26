//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_PetActorList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_PetActorList

var Actor ExludedPet;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPawn WillowPawn;
    local array<Actor> AllPets;
    local Actor Pet;
    local ObjectListIterationBehaviorData IterationData;

    WillowPawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPawn(ContextObject);
    if (WillowPawn == none) 
    {
        return;
    }

    WillowPawn.GetPetActors(AllPets);
    IterationData = new class'ZazkBehaviorFramework.ObjectListIterationBehaviorData';
    foreach AllPets(Pet)
    {
        if (Pet != none && Pet != ExludedPet) 
        {
            IterationData.IteratedObject = Pet;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }
    }
}

defaultproperties
{
    IterationBPDEventName='CE_OnBehaviorPetActorListIteration'
}
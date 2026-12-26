//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetSkeletalMeshFromPawn extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetSkeletalMeshFromPawn

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Pawn Pawn;
    local SkeletalMeshComponent SkeletalMesh;

    Pawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolvePawn(ContextObject);
    if (Pawn != none) 
    {
        SkeletalMesh = Pawn.Mesh;
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, SkeletalMesh);
}

defaultproperties
{
    //Output[0] = SkeletalMeshComponent (SkeletalMeshComponent)
}
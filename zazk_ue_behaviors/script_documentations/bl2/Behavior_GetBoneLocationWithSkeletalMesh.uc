//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetBoneLocationWithSkeletalMesh extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetBoneLocationWithSkeletalMesh

var name BoneName;
var int BoneIndex;
var int Space;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Vector BoneLocation;
    local SkeletalMeshComponent SkeletalMesh;

    SkeletalMesh = SkeletalMeshComponent(ContextObject);
    if (SkeletalMesh != none) 
    {
        if (BoneName != '') 
        {
            BoneLocation = SkeletalMesh.GetBoneLocation(BoneName, Space);
        }
        else if (BoneIndex > 0)
        {
            BoneLocation = SkeletalMesh.GetBoneLocation(SkeletalMesh.GetBoneName(BoneIndex), Space);
        } 
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishVectorOutputVariable(KernelInfo, BoneLocation);
}

defaultproperties
{
    BoneIndex=-1
    //Output[0] = Bone Location (Vector)
}


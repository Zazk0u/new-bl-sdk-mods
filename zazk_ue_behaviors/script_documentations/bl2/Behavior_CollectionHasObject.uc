//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_CollectionHasObject extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_CollectionHasObject

var ObjectCollectionDefinition CollectionDefinition; // ZazkBehaviorFramework.ObjectCollectionDefinition
var Object Object;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local int Index;

    if (CollectionDefinition != none) 
    {
        for (Index = 0; Index < CollectionDefinition.Collection.Length; Index++)
        {
            if (CollectionDefinition.Collection[Index] == Object) 
            {
                Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, Index);
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
                return;
            }
        }
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, 0);
    Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Collection Has Object")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Collection Doesn't Have Object")
    //Output[0] = Index Of The Object (int)
}
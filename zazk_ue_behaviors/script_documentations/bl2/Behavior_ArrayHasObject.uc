//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ArrayHasObject extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ArrayHasObject

var array<Object> ContextArray;
var Object Object;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    local int Index;

    for (Index = 0; Index < ContextArray.Length; Index++)
    {
        if (ContextArray[Index] == Object) 
        {
            Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, Index); 
            Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
            return;
        }
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, 0);
    Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Array Has Object")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Array Doesn't Have Object")
    //Output[0] = Index Of The Object (int)
}
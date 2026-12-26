//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ArrayAt extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ArrayAt

var int Index;
var transient array<Object> ContextArray;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, ContextArray.Length);
    if(Index < ContextArray.Length) 
    {
        Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, Index + 1);
        Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, ContextArray[index]);
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.PublishIntOutputVariable(KernelInfo, 0);
        Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, none);
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}


defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Loop Iteration")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Loop End")
    //Output[0] = Length (Int)
    //Output[1] = New Index (Int)
    //Output[2] = Object At Index (Object)
}
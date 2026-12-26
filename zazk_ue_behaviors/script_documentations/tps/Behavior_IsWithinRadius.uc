//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_IsWithinRadius extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_IsWithinRadius

var AttributeInitializationData Radius;
var bool bUseDistanceSquared;
var Vector LocationA;
var Vector LocationB;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local float Distance, RadiusValue;

    Distance = bUseDistanceSquared ? VSizeSq(LocationA - LocationB) : VSize(LocationA - LocationB);
    RadiusValue = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(Radius, ContextObject);
    if (Distance <= RadiusValue) 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
    }
}


defaultproperties
{
    Radius=(BaseValueConstant=512.000000)
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Within Radius")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Not Within Radius")
}

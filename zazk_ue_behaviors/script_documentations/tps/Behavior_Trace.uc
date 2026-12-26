//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_Trace extends BehaviorTraceBase; // ZazkBehaviorFramework.Default__Behavior_Trace

var bool bFastTraceOnly;
var bool bComplexCollision;
var bool bTraceActors;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local IWorldBody WorldBodyInterface;
    local Actor TraceActor;
    local TraceHitInfo HitObjectInfo;
    local Vector HitLocation, HitNormal, TrueTraceStart, TrueTraceEnd;
    local bool HitSomething;
    local Object HitObject;

    WorldBodyInterface = ContextObject.QueryInterface(class'Engine.IWorldBody');
    TraceActor = GetTraceActor(ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);

    if(WorldBodyInterface == none || TraceActor == none)
    { 
        PublishBehaviorOutput(KernelInfo, HitObject, HitLocation, HitNormal, HitObjectInfo);
        ActivateBehaviorOutputLink(KernelInfo, HitSomething);
        return;
    }

    CalculateTrueTraceLocations(WorldBodyInterface, TraceActor, TrueTraceStart, TrueTraceEnd);
    if(bFastTraceOnly)
    {
        HitSomething = !TraceActor.FastTrace(TrueTraceEnd, TrueTraceStart, TraceExtent, bComplexCollision);
        if (bDoDebugTrace) 
        {
            class'ZazkBehaviorFramework.BehaviorUtils'.static.DrawDebugFastTrace(TrueTraceStart, TrueTraceEnd, TraceExtent, HitSomething, DebugTraceDuration);
        }
    }
    else
    {
        HitObject = TraceActor.Trace(HitLocation, HitNormal, TrueTraceEnd, TrueTraceStart, bTraceActors, TraceExtent, HitObjectInfo, TraceFlag(), bComplexCollision);
        if (HitObject != none) 
        {
            HitSomething = true;
        }
        PublishBehaviorOutput(KernelInfo, HitObject, HitLocation, HitNormal, HitObjectInfo);
        if (bDoDebugTrace) 
        {
            class'ZazkBehaviorFramework.BehaviorUtils'.static.DrawDebugTrace(TrueTraceStart, TrueTraceEnd, HitLocation, HitNormal, HitObjectInfo, TraceExtent, HitSomething, DebugTraceDuration);
            class'ZazkBehaviorFramework.BehaviorUtils'.static.PrintDebugTraceInfo(TraceActor, HitObject, HitObjectInfo, self);
        }
    }

    ActivateBehaviorOutputLink(KernelInfo, HitSomething);
}


function PublishBehaviorOutput(out BehaviorKernelInfo KernelInfo, Object HitObject, Vector HitLocation, Vector HitNormal, TraceHitInfo HitObjectInfo)
{
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, HitObject);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishVectorOutputVariable(KernelInfo, HitLocation);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishVectorOutputVariable(KernelInfo, HitNormal);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, HitObjectInfo.HitComponent);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, HitObjectInfo.Material);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, HitObjectInfo.PhysMaterial);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishIntOutputVariable(KernelInfo, GetBoneIndex(HitObject, HitObjectInfo));
}

defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Hit Something")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Hit Nothing")
    //Output[0] = HitObject (Object)
    //Output[1] = HitLocation (Vector)
    //Output[2] = HitNormal (Vector)
    //Output[3] = HitComponent (PrimitiveComponent)
    //Output[4] = HitMaterial (Material)
    //Output[5] = HitPhysMat (PhysicalMaterial)
    //Output[6] = BoneIndex (Int)
}
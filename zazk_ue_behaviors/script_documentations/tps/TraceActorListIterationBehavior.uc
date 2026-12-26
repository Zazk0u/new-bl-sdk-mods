//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class TraceActorListIterationBehavior extends ObjectListIterationBehaviorBase;

protected function GetAllParametersForBPDEvent(out BehaviorKernelInfo KernelInfo, Object SelfObject, int LinkID, name EventName, ObjectListIterationBehaviorData IterationData, out array<BehaviorVariableValue> AllParameters) 
{
    local TraceActorListIterationBehaviorData TraceIterationData;

    AllParameters.Length = 7;
    TraceIterationData = TraceActorListIterationBehaviorData(IterationData);
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[0], TraceIterationData.IteratedObject);   // Actor
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetVectorBehaviorVariable(AllParameters[1], TraceIterationData.HitLocation);      // Vector
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetVectorBehaviorVariable(AllParameters[2], TraceIterationData.HitNormal);        // Vector
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[3], TraceIterationData.HitComponent);     // PrimitiveComponent
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[4], TraceIterationData.HitMaterial);      // Material 
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[5], TraceIterationData.HitPhysMat);       // PhysicalMaterial
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetIntBehaviorVariable(AllParameters[6], TraceIterationData.BoneIndex);           // Int 
}
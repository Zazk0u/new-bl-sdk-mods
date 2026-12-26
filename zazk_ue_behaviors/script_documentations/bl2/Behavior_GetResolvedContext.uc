//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetResolvedContext extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetResolvedContext

var array<AttributeContextResolver> ContextResolverChain;
var AttributeDefinitionBase _CachedAttributeDefinition;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Object ResolvedContext;

    if (_CachedAttributeDefinition == none) 
    {
        _CachedAttributeDefinition = new class'Engine.AttributeDefinition';
    }

    _CachedAttributeDefinition.ContextResolverChain = ContextResolverChain;
    ResolvedContext = _CachedAttributeDefinition.ResolveContext(ContextObject);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ResolvedContext);
}

defaultproperties
{
    //Output[0] = Resolved Context (Object)
}
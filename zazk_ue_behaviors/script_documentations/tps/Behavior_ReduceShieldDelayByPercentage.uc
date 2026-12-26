//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_ReduceShieldDelayByPercentage extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_ReduceShieldDelayByPercentage

var AttributeInitializationData PercentageToReduce;
var BehaviorContextData PercentageContext;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowPawn Pawn;
    local ResourcePool ResourcePool;
    local float Delay, DelayToRemove;
    local Object PercentageContextObject;

    Pawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPawn(ContextObject);
    if (Pawn == none || Pawn.ShieldArmor.Data == none) 
    { 
        return;
    }

    ResourcePool = Pawn.ShieldArmor.Data;
    Delay = ResourcePool.OnIdleRegenerationDelay;
    PercentageContextObject = GetBehaviorContext(PercentageContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    DelayToRemove = Delay * FMax(class'AttributeInitializationDefinition'.static.EvaluateInitializationData(PercentageToReduce, PercentageContextObject), 1);
    ResourcePool.PoolIdleDelayStartTime -= DelayToRemove;

}

defaultproperties
{
    PercentageToReduce=(BaseValueConstant=1.0)
}
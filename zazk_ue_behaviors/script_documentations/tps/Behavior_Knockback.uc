//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_Knockback extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_Knockback

var AttributeInitializationData Momentum;
var BehaviorContextData MomentumContext;
var Vector Direction;
var Vector MaxVelocity; // Game will crash if you give a WillowAIPawn too much velocity, limiting it in case.

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPawn WillowPawn;
    local Vector Velocity;
    local float MomentumValue;
    local Object MomentumObjectContext;
    
    WillowPawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPawn(ContextObject);
    if(WillowPawn == none)
    {
        return;
    }
    
    MomentumObjectContext = GetBehaviorContext(MomentumContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    MomentumValue = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(Momentum, MomentumObjectContext);
    
    Velocity = Direction * MomentumValue;
    Velocity.X = FClamp(Velocity.X, -MaxVelocity.X, MaxVelocity.X);
    Velocity.Y = FClamp(Velocity.Y, -MaxVelocity.Y, MaxVelocity.Y);
    Velocity.Z = FClamp(Velocity.Z, -MaxVelocity.Z, MaxVelocity.Z);

    WillowPawn.HandleMomentum(Velocity, WillowPawn.Location, none);
}

defaultproperties
{
    MaxVelocity=(X=5000.0,Y=5000.0,Z=5000.0)
    Direction=(X=0.0,Y=0.0,Z=1.0)
}
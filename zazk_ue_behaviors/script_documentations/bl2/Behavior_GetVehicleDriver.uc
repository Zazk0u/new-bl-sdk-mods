//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetVehicleDriver extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetVehicleDriver

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Vehicle Vehicle;
    local Pawn DriverPawn;

    Vehicle = Vehicle(ContextObject);
    if (Vehicle != none) 
    {
        DriverPawn = Vehicle.Driver;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, DriverPawn);
}

defaultproperties
{
    //Output[0] = Driver (Pawn)
}
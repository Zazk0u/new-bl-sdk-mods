//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_VehiclePassengerList extends ObjectListIterationBehaviorBase; // ZazkBehaviorFramework.Default__Behavior_VehiclePassengerList

var bool bExludeDriver;
var Pawn ExludedPassenger;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowVehicle WillowVehicle;
    local Pawn Passenger;
    local ObjectListIterationBehaviorData IterationData;
    local VehicleSeatInstance Seat;

    WillowVehicle = WillowVehicle(ContextObject);
    if (WillowVehicle == none) 
    {
        return;
    }

    foreach WillowVehicle.Seats(Seat)
    {
        if (Seat.SeatPawn == none)  
        {
            continue;
        }

        Passenger = Seat.SeatPawn.Driver;
        if (Passenger != none && Passenger != ExludedPassenger && (!bExludeDriver || Passenger != WillowVehicle.Driver)) 
        {
            IterationData.IteratedObject = Passenger;
            ApplyOnIteratedObject(KernelInfo, IterationData, ContextObject, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
        }  
    }
}

defaultproperties
{
    IterationBPDEventName='ME_OnBehaviorVehiclePassengerListIteration'
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetPawn extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetPawn

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Pawn Pawn;
    
    if (Pawn(ContextObject) != none) 
    {
        Pawn = Pawn(ContextObject);
    }
    else if (Controller(ContextObject) != none) 
    {
        Pawn = Controller(ContextObject).Pawn;
    }
    else if (Actor(ContextObject) != none) 
    {
        Pawn = Actor(ContextObject).Instigator;
    }
    
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, Pawn);
}

defaultproperties
{
    //Output[0] = Pawn (Pawn)
}
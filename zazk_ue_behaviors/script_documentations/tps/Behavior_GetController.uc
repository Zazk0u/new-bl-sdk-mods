//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetController extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetController

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local Controller Controller;
    
    if (Controller(ContextObject) != none) 
    {
        Controller = Controller(ContextObject);
    }
    else if (Pawn(ContextObject) != none) 
    {
        Controller = Pawn(ContextObject).Controller;
    }
    else if (Actor(ContextObject) != none && Actor(ContextObject).Instigator != none) 
    {
        Controller = Actor(ContextObject).Instigator.Controller;
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, Controller);
}


defaultproperties
{
    //Output[0] = Controller (Controller)
}
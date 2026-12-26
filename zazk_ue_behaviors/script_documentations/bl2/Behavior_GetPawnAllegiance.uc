//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetPawnAllegiance extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetPawnAllegiance

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local ITargetable TargetableInterface;
    local PawnAllegiance CurrentPawnAllegiance, DefaultPawnAllegiance;

    TargetableInterface = ContextObject.QueryInterface(class'ITargetable');
    if (TargetableInterface != none) 
    {
        CurrentPawnAllegiance = TargetableInterface.GetObjectAllegiance();
        DefaultPawnAllegiance = TargetableInterface.GetDefaultAllegiance();
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, CurrentPawnAllegiance);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, DefaultPawnAllegiance);
}

defaultproperties
{
    //Output[0] = Current Pawn Allegiance (PawnAllegiance)
    //Output[1] = Default Pawn Allegiance (PawnAllegiance)
}
//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_Gib extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_Gib

var bool bOnlyIfGibTriggersExist;
var bool bHideIfCannotGib;
var Controller OverrideInstigator;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPawn WillowPawn;

    WillowPawn = WillowPawn(ContextObject);

    if((WillowPawn == none) && ContextObject.IsA('Controller'))
    {
        WillowPawn = WillowPawn(Controller(ContextObject).Pawn);
    }

    if(WillowPawn == none)
    {
        return;
    }

    if(OverrideInstigator == none)
    {
        OverrideInstigator = ((WillowPawn.Instigator != none) ? WillowPawn.Instigator.Controller : none);
    }

    if(!bOnlyIfGibTriggersExist || (WillowPawn.MyDeathDef != none) && WillowPawn.MyDeathDef.GibTriggers.Length > 0)
    {
        WillowPawn.bDidServerGibPawn = true;
        WillowPawn.TryFullBodyGib(0.0000000, OverrideInstigator, none, none, WillowPawn.TakeHitLocation, WillowPawn.TearOffMomentum);
    }

    if(bHideIfCannotGib && !WillowPawn.bGibbed)
    {
        WillowPawn.SetHidden(true);

        if((WillowPawn.WorldInfo != none) && WillowPawn.WorldInfo.NetMode != Engine.WorldInfo.ENetMode.NM_Client)
        {
            WillowPawn.bSkipHiddenReplication = true;
            WillowPawn.bDidServerGibPawn = true;
            WillowPawn.bNetDirty = true;
        }
    }
}

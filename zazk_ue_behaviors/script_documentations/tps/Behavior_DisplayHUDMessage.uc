//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_DisplayHUDMessage extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_DisplayHUDMessage

var string MessageText;
var float Duration;
var bool bOutputFloat;
var float MessageFloat;
var bool bOutputInt;
var int MessageInt;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local string Message;
    local WillowPlayerController WillowPlayerController;

    WillowPlayerController = ResolveController(ContextObject);
    if(WillowPlayerController != none)
    {        
        Message @= MessageText;
        if(bOutputFloat)
        {            
            Message @= string(MessageFloat);
        }
        if(bOutputInt)
        {            
            Message @= string(MessageInt);
        }
        WillowPlayerController.DisplayHUDMessage(Engine.LocalMessage.ELocalMessageType.LMT_Training, Message, Duration, MakeColor(255, 255, 255, 255));
    }
}

protected function WillowPlayerController ResolveController(Object Obj)
{
    local WillowPlayerPawn WillowPlayerPawn;

    if(WillowPlayerController(Obj) != none)
    {
        return WillowPlayerController(Obj);        
    }
    else
    {
        if(Pawn(Obj) != none)
        {
            return WillowPlayerController(Pawn(Obj).Controller);            
        }
        else
        {
            if(Weapon(Obj) != none)
            {
                WillowPlayerPawn = WillowPlayerPawn(Weapon(Obj).Owner);
                if(WillowPlayerPawn != none)
                {
                    return WillowPlayerController(WillowPlayerPawn.Controller);
                }                
            }
            else
            {
                if(ActionSkill(Obj) != none)
                {
                    WillowPlayerPawn = WillowPlayerPawn(ActionSkill(Obj).Owner);
                    if(WillowPlayerPawn != none)
                    {
                        return WillowPlayerController(WillowPlayerPawn.Controller);
                    }
                }
            }
        }
    }
    return none;
}

defaultproperties
{
    Duration=4.0000000
}
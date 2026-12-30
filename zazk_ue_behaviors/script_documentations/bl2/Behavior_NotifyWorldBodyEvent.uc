//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_NotifyWorldBodyEvent extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_NotifyWorldBodyEvent
// This is designed to be used for FiringModeDefinition.
// This call a BPD event on the weapon and skills which output:
// - The weapon instigator's controller.
// - The weapon instigator.
// - The weapon.
// - The actor hit by the bullet if the behavior was called from a FiringModeDefinition's on hit behaviors.
// - The WorldBody.
// - The WorldBody's location.
// - The WorldBody's rotation.
// - The WorldBody's velocity.

var bool bNotifyWeapon;
var array<SkillDefinition> AllSkillsToNotify;
var name EventName;
var int LinkID;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) // WorldBody is used as the SelfObject for a FiringModeDefinition's behaviors.
{
    local WorldBody WorldBody;
    local WillowWeapon Weapon;
    local Pawn Instigator;
    local Controller Controller;

    WorldBody = WorldBody(ContextObject);
    if (WorldBody != none) 
    {
        Weapon = WillowWeapon(WorldBody.AdditionalQueryInterfaceSource);
        Instigator = WorldBody.Instigator;
        if (Instigator != none) 
        {
            Controller = Instigator.Controller;
        }
    }

    if (Weapon != none && bNotifyWeapon) 
    {
        CallBPDEvent(Weapon, WorldBody, Weapon, Instigator, Controller, OtherEventParticipantObject);
    }

    if (Controller != none && AllSkillsToNotify.Length != 0) 
    {
        CallSkillBPDEvents(WorldBody, Weapon, Instigator, Controller, OtherEventParticipantObject);
    }
}

function CallBPDEvent(Object EventContext, WorldBody WorldBody, Weapon Weapon, Pawn Instigator, Controller Controller, Object OtherEventParticipantObject) 
{
    local array<BehaviorVariableValue> AllParameters;

    GetParameters(WorldBody, Weapon, Instigator, Controller, OtherEventParticipantObject, AllParameters);
    class'ZazkBehaviorFramework.BehaviorEventUtils'.static.BroadcastEvent(EventContext, EventName,, AllParameters, LinkID);
}

function CallSkillBPDEvents(WorldBody WorldBody, Weapon Weapon, Pawn Instigator, Controller Controller, Object OtherEventParticipantObject) 
{
    local array<BehaviorVariableValue> AllParameters;
    local SkillDefinition SkillToNotify;

    GetParameters(WorldBody, Weapon, Instigator, Controller, OtherEventParticipantObject, AllParameters);
    class'ZazkbehaviorFramework.BehaviorEventUtils'.static.NotifyEventForAllSkills(Controller, EventName, AllSkillsToNotify, AllParameters, LinkID);
}

function GetParameters(WorldBody WorldBody, Weapon Weapon, Pawn Instigator, Controller Controller, Object OtherEventParticipantObject, out array<BehaviorVariableValue> AllParameters) 
{
    AllParameters.Length = 11;
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[0], Controller);                                  // Controller
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[1], Instigator);                                  // Pawn
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[2], Weapon);                                      // Weapon
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[3], OtherEventParticipantObject);                 // Actor
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetObjectBehaviorVariable(AllParameters[4], WorldBody);                                   // WorldBody
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetVectorBehaviorVariable(AllParameters[5], WorldBody.GetWorldBodyLocation());            // Vector
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetVectorBehaviorVariable(AllParameters[6], Vector(WorldBody.GetWorldBodyRotation()));    // Vector
    Class'GearboxFramework.BehaviorProviderDefinition'.static.SetVectorBehaviorVariable(AllParameters[7], WorldBody.GetWorldBodyVelocity());            // Vector
}

defaultproperties
{
    EventName="CE_OnWorldBodyEvent"
    LinkID=0
}

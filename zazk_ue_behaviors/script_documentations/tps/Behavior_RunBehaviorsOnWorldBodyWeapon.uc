//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_RunBehaviorsOnWorldBodyWeapon extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_RunBehaviorsOnWorldBodyWeapon
// This is designed to be used for FiringModeDefinition.
// WorldBody is used as the SelfObject for a FiringModeDefinition's behaviors.
// This run behaviors on the weapon which created the WorldBody.

var array<BehaviorBase> AllBehaviors;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WorldBody WorldBody;
    local WillowWeapon Weapon;

    WorldBody = WorldBody(ContextObject);
    if (WorldBody != none) 
    {
        Weapon = WillowWeapon(WorldBody.AdditionalQueryInterfaceSource);
        if (Weapon != none) 
        {
            // You lose the original instigator object context so use the weapon with its 'PawnUsingThisWeapon' instance data instead.
            RunBehaviors(AllBehaviors, Weapon, WorldBody, OtherEventParticipantObject, EventData);
        }
    }
}

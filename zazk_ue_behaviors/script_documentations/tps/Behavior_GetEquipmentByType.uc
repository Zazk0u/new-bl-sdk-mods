//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetEquipmentByType extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetEquipmentByType

var BehaviorUtils.EEquipmentType EquipmentType;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowPawn WillowPawn;
    local Inventory Equipment;

    WillowPawn = Class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowPawn(ContextObject);
    if (WillowPawn != none) 
    {
        Equipment = Class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveEquipmentWithEquipmentType(WillowPawn, EquipmentType);
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, Equipment);
}

defaultproperties
{
    EquipmentType=ET_Weapon 
    //Output[0] = Equipment (Inventory)
}
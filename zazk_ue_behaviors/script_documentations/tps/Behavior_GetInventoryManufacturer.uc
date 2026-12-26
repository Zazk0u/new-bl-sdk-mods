//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetInventoryManufacturer extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetInventoryManufacturer

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowInventory WillowInventory;
    local ManufacturerDefinition ManufacturerDefinition;

    WillowInventory = WillowInventory(ContextObject);
    if (WillowInventory != none) 
    {
        ManufacturerDefinition = WillowInventory.GetManufacturer();
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, ManufacturerDefinition);
}


defaultproperties
{
    //Output[0] = ManufacturerDefinition (ManufacturerDefinition)
}
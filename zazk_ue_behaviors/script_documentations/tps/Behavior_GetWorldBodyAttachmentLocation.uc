//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetWorldBodyAttachmentLocation extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetWorldBodyAttachmentLocation

var name AttachmentName;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local IWorldBody WorldBody;
    local Vector AttachmentLocation;

    WorldBody = ContextObject.QueryInterface(class'IWorldBody');
    if (WorldBody != none) 
    {
        WorldBody.GetWorldBodyAttachmentLocation(AttachmentName, AttachmentLocation);
    }

    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishVectorOutputVariable(KernelInfo, AttachmentLocation);
}


defaultproperties
{
    //Output[0] = Attachment Location (Vector)
}
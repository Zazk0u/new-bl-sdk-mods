//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_DrawDebugSphere extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_DrawDebugSphere

var Vector Location;
var bool bUseContextLocation;
var name AttachmentName;
var float Duration;
var float Radius;
var Vector RGBColor;
var int Segments;
var bool bPersistentLines;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData) 
{
    local WillowPlayerController PC;
    local Vector DrawLocation;
    local IWorldBody WorldBodyInterface;

    DrawLocation = Location;
    if (bUseContextLocation) 
    {
        WorldBodyInterface = ContextObject.QueryInterface(Class'Engine.IWorldBody');
        if (WorldBodyInterface != none)
        {
            if (AttachmentName != '') 
            {
                WorldBodyInterface.GetWorldBodyAttachmentLocation(AttachmentName, DrawLocation);
            }
            else 
            {
                DrawLocation = WorldBodyInterface.GetWorldBodyLocation();
            }
        }
    }

    PC = class'ZazkBehaviorFramework.BehaviorUtils'.static.GetWillowPlayerController();
    PC.DrawDebugSphere(DrawLocation, Radius, Segments, RGBColor.X, RGBColor.Y, RGBColor.Z, bPersistentLines, Duration);
}

defaultproperties
{
    Radius=25.0
    Segments=32
    RGBColor=(X=255.0, Y=0.0, Z=255.0)
    bPersistentLines=true
    Duration=10.0
}
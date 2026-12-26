//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_PlayHUDMovieAmmoAbsorbed extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_PlayHUDMovieAmmoAbsorbed
// Play the hud ammo absorbed effect who play next to your shield bar, in case you ever want to rework it.

var Class<DamageType> InstantHitDamageType;
var WillowDamageTypeDefinition DamageTypeDefinition;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{ 
    local WillowPlayerController WillowPlayerController;
    local WillowHUDGFxMovie HUDMovie;

    WillowPlayerController = WillowPlayerController(class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveController(ContextObject));
    if (WillowPlayerController == none || WillowPlayerController.myHUD == none || WillowHUD(WillowPlayerController.myHUD).GetHUDMovie() == none) 
    {
        return;
    }

    HUDMovie = WillowHUD(WillowPlayerController.myHUD).GetHUDMovie();
    HUDMovie.AmmoAbsorbed(InstantHitDamageType, DamageTypeDefinition);
}
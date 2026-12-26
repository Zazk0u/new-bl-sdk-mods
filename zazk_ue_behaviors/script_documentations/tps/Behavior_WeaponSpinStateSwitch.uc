//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_WeaponSpinStateSwitch extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_WeaponSpinStateSwitch

enum ESpinPartType
{
    SPT_Barrel,
    SPT_Magazine
};

var ESpinPartType SpinPartType;
var bool bUsePawnOffhandWeaponIfContextIsPawn;

protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local WillowWeapon Weapon;
    local WillowWeapon.EWeaponSpinState Spinstate;

    Weapon = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveWillowWeapon(ContextObject, bUsePawnOffhandWeaponIfContextIsPawn);
    if (Weapon != none) 
    {
        if (SpinPartType == SPT_Barrel) 
        {
            Spinstate = Weapon.BarrelSpinState;
        }
        else if (SpinPartType == SPT_Magazine) 
        {
            Spinstate = Weapon.MagazineSpinState;
        }

        switch (Spinstate)
        {
            case WillowGame.WillowWeapon.EWeaponSpinState.SPIN_STATE_None:
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
                break;
            
            case WillowGame.WillowWeapon.EWeaponSpinState.SPIN_STATE_SpinningUp:
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 1);
                break;
            
            case WillowGame.WillowWeapon.EWeaponSpinState.SPIN_STATE_FullySpunUp:
                Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 2);
                break;
        
            default:
                break;
        }
    }
    else 
    {
        Class'GearboxFramework.BehaviorKernel'.static.ActivateBehaviorOutputLink(KernelInfo, 0);
    }
}


defaultproperties
{
    Context=(bSupportsDefaultOutputLink=0)
    //OutputLinks[0]=(LinkId=0,LinkDesc="Not Spinning")
    //OutputLinks[1]=(LinkId=1,LinkDesc="Spinning Up")
    //OutputLinks[2]=(LinkId=2,LinkDesc="Fully spun Up")
}
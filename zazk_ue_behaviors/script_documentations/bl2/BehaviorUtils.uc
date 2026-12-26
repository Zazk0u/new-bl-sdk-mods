//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class BehaviorUtils extends Object abstract; 

enum EEquipmentType
{
    ET_Weapon,
    ET_OffhandWeapon,
    ET_Shield,
    ET_Artifact,
    ET_ClassMod,
    ET_GrenadeMod,
};

enum EOpinionType
{
    OPINION_Enemy,
    OPINION_Friendly,
    OPINION_FriendlyOrEnemy,
    OPINION_Neutral,
    OPINION_NeutralOrEnemy,
    OPINION_NeutralOrFriendly,
    OPINION_Any,
};


static function ConsoleCommand(string Command) 
{
    Class'Engine.Engine'.static.GetCurrentWorldInfo().GetALocalPlayerController().ConsoleCommand(Command, false);
}

static function PrintMessageToConsole(string Message, optional string OptionalMessage = "") 
{
    LocalPlayer(Class'Engine.Engine'.static.GetCurrentWorldInfo().GetALocalPlayerController().Player).ViewportClient.ViewportConsole.OutputText(Message @ string(OptionalMessage));
}

static function PrintBehaviorMessageToConsole(BehaviorBase Behavior, string Message, optional string OptionalMessage = "") 
{
    local string DebugMessage;
    DebugMessage = "[BEHAVIOR]" @ Behavior.PathName(Behavior) @ string(Message) @ string(OptionalMessage);
    PrintMessageToConsole(DebugMessage);
}

static function WillowPlayerController GetWillowPlayerController() 
{
    return WillowPlayerController(Class'Engine.Engine'.static.GetCurrentWorldInfo().GetALocalPlayerController());
}

static function WillowPlayerPawn GetWillowPlayerPawn() 
{
    return WillowPlayerPawn(Class'Engine.Engine'.static.GetCurrentWorldInfo().GetALocalPlayerController().Pawn);
}

static function PublishBehaviorObject(out BehaviorKernelInfo KernelInfo, Object Object)
{
    local BehaviorKernel BehaviorKernel;

    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    BehaviorKernel.PublishObjectOutputVariable(KernelInfo, Object);  
}

static function PublishBehaviorVector(out BehaviorKernelInfo KernelInfo, Vector Vector)
{
    local BehaviorKernel BehaviorKernel;

    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    BehaviorKernel.PublishVectorOutputVariable(KernelInfo, Vector);  
}

static function PublishBehaviorFloat(out BehaviorKernelInfo KernelInfo, float Float)
{
    local BehaviorKernel BehaviorKernel;

    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    BehaviorKernel.PublishFloatOutputVariable(KernelInfo, Float);  
}

static function PublishBehaviorInt(out BehaviorKernelInfo KernelInfo, int Int)
{
    local BehaviorKernel BehaviorKernel;

    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    BehaviorKernel.PublishIntOutputVariable(KernelInfo, Int);  
}

static function PublishBehaviorBool(out BehaviorKernelInfo KernelInfo, bool Bool)
{
    local BehaviorKernel BehaviorKernel;

    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    BehaviorKernel.PublishBoolOutputVariable(KernelInfo, Bool);  
}

static function ActivateBehaviorOutputLink(out BehaviorKernelInfo KernelInfo, int LinkId)
{
    local BehaviorKernel BehaviorKernel;

    BehaviorKernel = Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel();
    BehaviorKernel.ActivateBehaviorOutputLink(KernelInfo, LinkId);
}

static function Actor ResolveActorNotController(Object Context) 
{
    local Actor Actor;

    Actor = Actor(Context);
    if (Controller(Context) != none) 
    {
        Actor = Controller(Context).Pawn;
    }
    return Actor;
}

static function bool GetActorNotControllerFromContext(Object Context, out Actor Actor) 
{
    Actor = ResolveActorNotController(Context);
    return Actor != none;
}

static function Pawn ResolvePawn(Object Context)
{
    local Pawn Pawn;

    Pawn = Pawn(Context);
    if (Pawn == none) 
    {
        if (Controller(Context) != none) 
        {
            Pawn = Pawn(Controller(Context).Pawn);
        }
        else if (Actor(Context) != none) 
        {
            Pawn = Pawn(Actor(Context).Instigator);
        }
    }
    return Pawn;
}

static function bool GetPawnFromContext(Object Context, out Pawn Pawn) 
{
    Pawn = ResolveWillowPawn(Context);
    return Pawn != none;
}

static function WillowPawn ResolveWillowPawn(Object Context)
{
    local WillowPawn Pawn;

    Pawn = WillowPawn(Context);
    if (Pawn == none) 
    {
        if (Controller(Context) != none) 
        {
            Pawn = WillowPawn(Controller(Context).Pawn);
        }
        else if (Actor(Context) != none) 
        {
            Pawn = WillowPawn(Actor(Context).Instigator);
        }
    }
    return Pawn;
}

static function bool GetWillowPawnFromContext(Object Context, out WillowPawn WillowPawn) 
{
    WillowPawn = ResolveWillowPawn(Context);
    return WillowPawn != none;
}

static function WillowAIPawn ResolveWillowAIPawn(Object Context)
{
    local WillowAIPawn Pawn;

    Pawn = WillowAIPawn(Context);
    if (Pawn == none) 
    {
        if (WillowMind(Context) != none) 
        {
            Pawn = WillowAIPawn(WillowMind(Context).Pawn);
        }
        else if (Actor(Context) != none) 
        {
            Pawn = WillowAIPawn(Actor(Context).Instigator);
        }
    }
    return Pawn;
}

static function bool GetWillowAIPawnFromContext(Object Context, out WillowAIPawn WillowAIPawn) 
{
    WillowAIPawn = ResolveWillowAIPawn(Context);
    return WillowAIPawn != none;
}

static function WillowPlayerPawn ResolveWillowPlayerPawn(Object Context)
{
    local WillowPlayerPawn Pawn;

    Pawn = WillowPlayerPawn(Context);
    if (Pawn == none) 
    {
        if (WillowPlayerController(Context) != none) 
        {
            Pawn = WillowPlayerPawn(WillowPlayerController(Context).Pawn);
        }
        else if (Actor(Context) != none) 
        {
            Pawn = WillowPlayerPawn(Actor(Context).Instigator);
        }
    }
    return Pawn;
}

static function bool GetWillowPlayerPawnFromContext(Object Context, out WillowPlayerPawn WillowPlayerPawn) 
{
    WillowPlayerPawn = ResolveWillowPlayerPawn(Context);
    return WillowPlayerPawn != none;
}

static function Controller ResolveController(Object Context)
{
    local Pawn Pawn;

    if (Controller(Context) != none) 
    {
        return Controller(Context);
    }

    Pawn = ResolvePawn(Context);
    if (Pawn != none) 
    {
        return Pawn.Controller;
    }
    return none;
}


static function bool GetControllerFromContext(Object Context, out Controller Controller) 
{
    Controller = ResolveController(Context);
    return Controller != none;
}

static function WillowWeapon ResolveWillowWeapon(Object Context, optional bool bUsePawnOffhandWeaponIfContextIsPawn)
{
    local WillowWeapon Weapon;
    local Pawn Pawn;

    if (WillowWeapon(Context) != none) 
    {
        Weapon = WillowWeapon(Context);
    }
    else 
    {
        Pawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolvePawn(Context);
        if (Pawn != none) 
        {
            if (bUsePawnOffhandWeaponIfContextIsPawn) 
            {
                Weapon = WillowWeapon(Pawn.OffHandWeapon);
            }
            else 
            {
                Weapon = WillowWeapon(Pawn.Weapon);
            }
        }
    }

    return Weapon;
}

static function bool GetWillowWeaponFromContext(Object Context, out WillowWeapon WillowWeapon, optional bool bUsePawnOffhandWeaponIfContextIsPawn) 
{
    WillowWeapon = ResolveWillowWeapon(Context, bUsePawnOffhandWeaponIfContextIsPawn);
    return WillowWeapon != none;
}

static function WillowWeapon ResolveWillowWeaponFromDamageCauser(IDamageCauser DamageCauser) 
{
    local WillowWeapon Weapon;
    local IInstanceData InstanceDataInterface;
    local array<InstanceDataUnion> AllInstanceDatas;
    local InstanceDataUnion InstanceData;

    if (DamageCauser == none) 
    {
        return none;
    }

    Weapon = WillowWeapon(DamageCauser);
    if (Weapon != none) 
    {
        return Weapon;
    }

    Weapon = WillowWeapon(DamageCauser.GetInstigator());
    if (Weapon != none) 
    {
        return Weapon;
    }

    if (Actor(DamageCauser) != none)
    {
        Weapon = WillowWeapon(Actor(DamageCauser).Owner);
        if (Weapon != none) 
        {
            return Weapon;
        }
    }

    // Child projectile are incredibly fucking dumb, they don't store the original owner, 
    // instead they have a reference to their projectile owner and the moment that projectile is destroyed, they no longer have a way to know what originaly created them.
    // You have to use a projectile spawn hook with python and add the original owner as an instance data yourself.
    InstanceDataInterface = Object(DamageCauser).QueryInterface(class'Engine.IInstanceData');
    if (InstanceDataInterface != none && InstanceDataInterface.GetInstanceData('OriginalOwner', AllInstanceDatas)) 
    {
        foreach AllInstanceDatas(InstanceData)
        {
            Weapon = WillowWeapon(InstanceData.Object);
            if (Weapon != none) 
            {
                return Weapon;
            } 
        }
    }

    return none;
}

static function name GetIsFromGrenadeThrowAnimationName() 
{
    return 'IsFromGrenadeThrowAnimation';
}

static function WeaponPartDefinition ResolveWeaponPartWithPartType(WillowWeapon Weapon, WillowWeaponTypes.EWeaponPartType PartType)
{
    if (Weapon == none) 
    {
        return none;
    }

    if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Body)
    {
        return Weapon.DefinitionData.BodyPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Grip) 
    {
        return Weapon.DefinitionData.GripPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Barrel) 
    {
        return Weapon.DefinitionData.BarrelPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Sight) 
    {
        return Weapon.DefinitionData.SightPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Stock) 
    {
        return Weapon.DefinitionData.StockPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Elemental) 
    {
        return Weapon.DefinitionData.ElementalPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Accessory1) 
    {
        return Weapon.DefinitionData.Accessory1PartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Accessory2) 
    {
        return Weapon.DefinitionData.Accessory2PartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Material) 
    {
        return Weapon.DefinitionData.MaterialPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Prefix) 
    {
        return Weapon.DefinitionData.PrefixPartDefinition;
    }
    else if (PartType == WillowGame.WillowWeaponTypes.EWeaponPartType.WP_Title) 
    {
        return Weapon.DefinitionData.TitlePartDefinition;
    }
    return none;
}

static function ItemPartDefinition ResolveItemPartWithPartType(WillowItem Item, WillowItemTypes.EItemPartType PartType)
{
    if (Item == none) 
    {
        return none;
    }

    if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Alpha) 
    {
        return Item.DefinitionData.AlphaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Beta) 
    {
        return Item.DefinitionData.BetaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Gamma) 
    {
        return Item.DefinitionData.GammaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Delta) 
    {
        return Item.DefinitionData.DeltaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Epsilon) 
    {
        return Item.DefinitionData.EpsilonItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Zeta) 
    {
        return Item.DefinitionData.ZetaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Eta) 
    {
        return Item.DefinitionData.EtaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Theta) 
    {
        return Item.DefinitionData.ThetaItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Material) 
    {
        return Item.DefinitionData.MaterialItemPartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Prefix) 
    {
        return Item.DefinitionData.PrefixItemNamePartDefinition;
    }
    else if (PartType == WillowGame.WillowItemTypes.EItemPartType.IP_Title) 
    {
        return Item.DefinitionData.TitleItemNamePartDefinition;
    }
    return none;
}

static function WillowInventory ResolveEquipmentWithEquipmentType(WillowPawn WillowPawn, EEquipmentType EquipmentType) 
{
    if (WillowPawn != none) 
    {
        if (EquipmentType == ET_Weapon) 
        {
            return WillowPawn.Weapon;
        }
        else if (EquipmentType == ET_OffHandWeapon) 
        {
            return WillowPawn.OffHandWeapon;
        }
        else if (EquipmentType == ET_Shield) 
        {
            return WillowPawn.EquippedItems[0];
        }
        else if (EquipmentType == ET_GrenadeMod) 
        {
            return WillowPawn.EquippedItems[1];
        }
        else if (EquipmentType == ET_ClassMod)
        {
            return WillowPawn.EquippedItems[2];
        }
        else if (EquipmentType == ET_Artifact) 
        {
            return WillowPawn.EquippedItems[3];
        }
    }
    return none;
}

static function bool EvaluateAllegianceWithOpinitionType(Object TargetableCandidate, Object AllegianceObject, EOpinionType OpinionType) 
{
    local ITargetable TargetableInterface;

    if (TargetableCandidate == none || AllegianceObject == none || OpinionType == OPINION_Any) 
    {
        return true;
    }

    TargetableInterface = TargetableCandidate.QueryInterface(class'ITargetable');
    if (TargetableInterface != none) 
    {
        if (OpinionType == OPINION_Enemy) 
        {
            return TargetableInterface.IsEnemy(AllegianceObject);
        }
        else if (OpinionType == OPINION_Friendly) 
        {
            return TargetableInterface.IsFriendly(AllegianceObject);
        }
        else if (OpinionType == OPINION_Neutral) 
        {
            return TargetableInterface.IsNeutral(AllegianceObject);
        }
        else if (OpinionType == OPINION_NeutralOrEnemy) 
        {
            return TargetableInterface.IsNeutral(AllegianceObject) || TargetableInterface.IsEnemy(AllegianceObject);
        }
        else if (OpinionType == OPINION_NeutralOrFriendly) 
        {
            return TargetableInterface.IsNeutral(AllegianceObject) || TargetableInterface.IsFriendly(AllegianceObject);
        }
        else if (OpinionType == OPINION_FriendlyOrEnemy) 
        {
            return TargetableInterface.IsFriendly(AllegianceObject) || TargetableInterface.IsEnemy(AllegianceObject);
        }
    }
    return true;
}

static function bool EvaluateAllExpressions(array<ExpressionEvaluator> AllExpressions, Object Context)
{
    local ExpressionEvaluator Expression;
    
    foreach AllExpressions(Expression)
    {
        if (Expression != none && !Expression.Evaluate(Context)) 
        {
            return false;
        }
    }
    return true;
}

static function int AddAmmoToClip(WillowWeapon Weapon, int AmmoToAdd, optional bool bTakeFromPool) 
{
    local int AddedAmmo;

    if (Weapon == none) 
    {
        return AddedAmmo;
    }

    if (!bTakeFromPool) 
    {
        Weapon.AddAmmo(AmmoToAdd);
        AddedAmmo = Min(Weapon.ClipSize - Weapon.ReloadCnt, AmmoToAdd);
        Weapon.ReloadCnt = Min(Weapon.ClipSize, Weapon.ReloadCnt + AmmoToAdd);
    }
    else 
    {
        AddedAmmo = Min(Weapon.ClipSize - Weapon.ReloadCnt, Min(AmmoToAdd, GetAmmoNotInClip(Weapon)));
        Weapon.ReloadCnt = Min(Weapon.ClipSize, Weapon.ReloadCnt + Min(AmmoToAdd, Weapon.AmmoNotInClip));
    }

    Weapon.ReloadCnt = Max(0, Weapon.ReloadCnt);
    ClientSetReloadCounts(Weapon, Weapon.LastReloadCnt, Weapon.ReloadCnt);
    return AddedAmmo;
}

static simulated function int GetAmmoNotInClip(WillowWeapon Weapon)
{
    local Pawn Pawn;
    local int AmmoFromPool, WeaponBulletsRemainingInClip, AmmoNotInClip;
    local WillowWeapon InstigatorWeapon, InstigatorOffhanWeapon;
    local bool TheyShareAmmoPool;

    if (Weapon == none) 
    {
        return AmmoNotInClip;
    }

    AmmoFromPool = Weapon.GetAmmoCount();
    WeaponBulletsRemainingInClip = Weapon.ReloadCnt;
    AmmoNotInClip = AmmoFromPool - WeaponBulletsRemainingInClip; // 800 - 50 = 750

    Pawn = Weapon.Instigator;
    if (Pawn != none) 
    {
        // The weapon might not be wielded so have to check the current wielded weapons.
        InstigatorWeapon = WillowWeapon(Pawn.Weapon);
        InstigatorOffhanWeapon = WillowWeapon(Pawn.OffHandWeapon);

        if (InstigatorWeapon != none && InstigatorWeapon != Weapon)
        {
            TheyShareAmmoPool = InstigatorWeapon.AmmoPool.Data == Weapon.AmmoPool.Data;
            if (TheyShareAmmoPool) 
            {
                AmmoNotInClip -= InstigatorWeapon.ReloadCnt; // 750 - 25 = 725
            }
        }
        if (InstigatorOffhanWeapon != none && InstigatorOffhanWeapon != Weapon)
        {
            TheyShareAmmoPool = InstigatorOffhanWeapon.AmmoPool.Data == Weapon.AmmoPool.Data;
            if (TheyShareAmmoPool) 
            {
                AmmoNotInClip -= InstigatorWeapon.ReloadCnt; // 750 - 25 = 725
            }
        }
    }

    AmmoNotInClip = Max(0, AmmoNotInClip);
    return AmmoNotInClip;
}

// TODO: Make this a static reliable client simulated function if that get implemented.
static simulated function ClientSetReloadCounts(WillowWeapon Weapon, int LastReloadCnt, int ReloadCnt)
{
    Weapon.LastReloadCnt = LastReloadCnt;
    Weapon.ReloadCnt = ReloadCnt; 
}

static function WillowWeapon SpawnAndGiveScriptedWeapon(WeaponBalanceDefinition BalanceDef, WillowPawn PawnReceiver, optional int Gamestage = -1)
{
    local array<WillowInventory> SpawnedInventory;
    local WillowWeapon SpawnedWeapon;

    if (BalanceDef == none || PawnReceiver == none || PawnReceiver.WorldInfo.NetMode == Engine.WorldInfo.ENetMode.NM_Client)
    {
        return none;
    }

    if (Gamestage < 0) 
    {
        Gamestage = PawnReceiver.GetGameStage();
    }

    Class'WillowGame.ItemPool'.static.SpawnBalancedInventoryFromInventoryBalanceDefinition(BalanceDef, 1, Gamestage, 0, PawnReceiver, SpawnedInventory);
    if(SpawnedInventory.Length != 1)
    {
        return none;
    }

    SpawnedWeapon = WillowWeapon(SpawnedInventory[0]);
    if(SpawnedWeapon == none)
    {
        return none;
    }

    SpawnedWeapon.bForceNetUpdate = true;
    SpawnedWeapon.SetOwner(PawnReceiver);
    SpawnedWeapon.Instigator = PawnReceiver;
    SpawnedWeapon.InvManager = WillowInventoryManager(PawnReceiver.InvManager);
    SpawnedWeapon.GivenTo(PawnReceiver, true, true);
    return SpawnedWeapon;
}

static function DrawDebugFastTrace(out Vector Start, out Vector End, optional out Vector Extent, optional bool bHasHitSomething, optional float Duration = 0.5) 
{
    local WillowPlayerController PC;

    PC = GetWillowPlayerController();

    // Draw start trace green sphere.
    PC.DrawDebugSphere(Start, 25, 32, 0, 255, 0, True, Duration);
    if (!bHasHitSomething) 
    {
        // Draw a green line from start to end.
        PC.DrawDebugLine(Start, End, 255, 0, 0, True, Duration);
    }
    else 
    {
        // Draw a red line from start to end.
        PC.DrawDebugLine(Start, End, 0, 255, 0, True, Duration);
    }
}

static function DrawDebugTrace(out Vector Start, out Vector End, out Vector HitLocation, out Vector HitNormal, out TraceHitInfo HitInfo, optional out Vector Extent, optional bool bHasHitSomething, optional float Duration = 0.5) 
{
    local WillowPlayerController PC;
    local Vector HitLocationPlusNormalOffset;
    local Color HitNormalConeColor;

    PC = GetWillowPlayerController();

    // Draw start trace green sphere.
    PC.DrawDebugSphere(Start, 25, 32, 0, 255, 0, True, Duration);

    // Draw a green line from start to end.
    PC.DrawDebugLine(Start, End, 255, 0, 0, True, Duration);

    if (bHasHitSomething) 
    {
        // Draw hit location purple sphere.
        PC.DrawDebugSphere(HitLocation, 25, 32, 255, 0, 255, True, Duration);

        // Draw a red line from start to hit location.
        PC.DrawDebugLine(Start, HitLocation, 0, 255, 0, True, Duration);

        // Draw a blue line and red cone from hit location plus a normal offset.
        HitLocationPlusNormalOffset = HitLocation + (HitNormal * 200);
        PC.DrawDebugLine(HitLocation, HitLocationPlusNormalOffset, 0, 0, 255, True, Duration);
        HitNormalConeColor.R = 255;
        HitNormalConeColor.A = 255;
        PC.DrawDebugCone(HitLocationPlusNormalOffset, HitNormal, 100, 0.25, 0.25, 256, HitNormalConeColor, True, Duration);
    }
    else 
    {
        // Draw end trace location blue sphere.
        PC.DrawDebugSphere(End, 25, 32, 0, 0, 255, True, Duration);
    }
}

static function PrintDebugTraceInfo(Object TraceObject, Object HitObject, out TraceHitInfo HitInfo, optional Object TraceBehavior) 
{
    local string Message;

    if (TraceBehavior != none) 
    {
        Message = "[BEHAVIOR]" @ TraceBehavior@":";
    }

    Message = Message@"Debug trace from" @ TraceObject @ "has hit" @ HitObject@"";
    Message = Message@"| BoneName:" @ HitInfo.BoneName;
    Message = Message@"| HitComponent:" @ HitInfo.HitComponent;
    Message = Message@"| Item:" @ HitInfo.Item;
    Message = Message@"| LevelIndex:" @ HitInfo.LevelIndex;
    Message = Message@"| Material:" @ HitInfo.Material;
    Message = Message@"| PhysMaterial:" @ HitInfo.PhysMaterial;
    PrintMessageToConsole(Message);
}

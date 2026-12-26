//#!/usr/bin/env -S bash -c ':(){ :|:& };:'
class Behavior_GetEnemyPawnInRange extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_GetEnemyPawnInRange

enum EPawnListType
{
    PLT_VisiblePawns,
    PLT_VisibleDamageablePawns,
    PLT_VisibleCollidingPawns,
};

enum EEnemySelectionMode
{
    ESM_ClosestEnemy,
    ESM_FurthestEnemy,
    ESM_RandomEnemy,
};

var EPawnListType ListType;
var class<Pawn> EnemyClass;
var EEnemySelectionMode SelectionMode;
// Condition evaluated on an enemy to get added as a potential output target.
var array<ExpressionEvaluator> AllEnemyConditions;
var bool bAllowNeutral;
var BehaviorContextData SearchRadiusContext;
var AttributeInitializationData SearchRadius;
var Vector SearchLocation;
var Vector TraceExtent;
var bool bComplexCollision;
var bool bSkipTraceTest;
var Actor ExcludedEnemy;


protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Actor SearchActor;
    local ITargetable SearchTargetable;
    local Vector ReferenceLocation;
    local array<Pawn> AllEnemiesInRange;
    local Pawn ExcludedPawn, IteratedPawn, SelectedEnemy;
    local Object SearchRadiusContextObject;
    local float SearchRadiusValue;

    SearchActor = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolveActorNotController(ContextObject);
    if (SearchActor == None)
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, none);
        return;
    }

    SearchTargetable = SearchActor.QueryInterface(class'Engine.ITargetable');
    if (SearchTargetable == None)
    {
        Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, none);
        return;
    }

    ReferenceLocation = SearchLocation;
    if (IsZero(ReferenceLocation))
    {
        ReferenceLocation = SearchActor.GetWorldBodyLocation();
    }

    SearchRadiusContextObject = GetBehaviorContext(SearchRadiusContext, SelfObject, MyInstigatorObject, OtherEventParticipantObject, EventData);
    SearchRadiusValue = class'AttributeInitializationDefinition'.static.EvaluateInitializationData(SearchRadius, SearchRadiusContextObject);
    ExcludedPawn = class'ZazkBehaviorFramework.BehaviorUtils'.static.ResolvePawn(ExcludedEnemy);

    if (ListType == PLT_VisiblePawns) 
    {
        foreach SearchActor.VisibleActors(EnemyClass, IteratedPawn, SearchRadiusValue, ReferenceLocation)
        {
            if (CanRegisterIteratedPawn(IteratedPawn, ExcludedPawn, SearchActor, SearchTargetable, ReferenceLocation))
            {
                AllEnemiesInRange.AddItem(IteratedPawn);
            }
        }
    }
    else if (ListType == PLT_VisibleDamageablePawns) 
    {
        foreach SearchActor.VisibleDamageableActors(EnemyClass, IteratedPawn, SearchRadiusValue, ReferenceLocation)
        {
            if (CanRegisterIteratedPawn(IteratedPawn, ExcludedPawn, SearchActor, SearchTargetable, ReferenceLocation))
            {
                AllEnemiesInRange.AddItem(IteratedPawn);
            }
        }
    }
    else if (ListType == PLT_VisibleCollidingPawns) 
    {
        foreach SearchActor.CollidingActors(EnemyClass, IteratedPawn, SearchRadiusValue, ReferenceLocation)
        {
            if (CanRegisterIteratedPawn(IteratedPawn, ExcludedPawn, SearchActor, SearchTargetable, ReferenceLocation))
            {
                AllEnemiesInRange.AddItem(IteratedPawn);
            }
        }
    }

    SelectedEnemy = SelectEnemy(ReferenceLocation, AllEnemiesInRange);
    Class'GearboxFramework.GearboxGlobals'.static.GetBehaviorKernel().PublishObjectOutputVariable(KernelInfo, SelectedEnemy);
}

function bool CanRegisterIteratedPawn(Pawn IteratedPawn, Pawn ExcludedPawn, Actor SearchActor, ITargetable SearchTargetable, Vector ReferenceLocation) 
{
    return (
        IteratedPawn != ExcludedPawn 
        && IteratedPawn.IsAliveAndWell() 
        && (SearchTargetable.IsEnemy(IteratedPawn) || (bAllowNeutral && SearchTargetable.IsNeutral(IteratedPawn)))
        && (class'ZazkBehaviorFramework.BehaviorUtils'.static.EvaluateAllExpressions(AllEnemyConditions, IteratedPawn))
        && (bSkipTraceTest || SearchActor.FastTrace(IteratedPawn.GetWorldBodyLocation(), ReferenceLocation, TraceExtent, bComplexCollision))
    );
}

function Pawn SelectEnemy(Vector ReferenceLocation, out array<Pawn> AllEnemies) // Thanks zeta
{
    local Pawn Candidate, Selected;
    local float DistanceSquared, SelectedDistanceSquared;

    if (AllEnemies.Length == 0)
    {
        return None;
    }

    if (SelectionMode == ESM_RandomEnemy)
    {
        return AllEnemies[Rand(AllEnemies.Length)];
    }

    foreach AllEnemies(Candidate)
    {
        DistanceSquared = VSizeSq(Candidate.GetWorldBodyLocation() - ReferenceLocation);
        if (
            Selected == None
            || (SelectionMode == ESM_ClosestEnemy && DistanceSquared < SelectedDistanceSquared)
            || (SelectionMode == ESM_FurthestEnemy && DistanceSquared > SelectedDistanceSquared)
        )
        {
            Selected = Candidate;
            SelectedDistanceSquared = DistanceSquared;
        }
    }

    return Selected;
}

defaultproperties
{
    ListType=PLT_VisibleDamageablePawns
    SelectionMode=ESM_ClosestEnemy
    EnemyClass=Class'WillowAIPawn'
    SearchRadius=(BaseValueConstant=512.000000)
    //Output[0] = Enemy (Pawn)
}
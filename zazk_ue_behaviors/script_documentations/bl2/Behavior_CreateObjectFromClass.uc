class Behavior_CreateObjectFromClass extends BehaviorBase; // ZazkBehaviorFramework.Default__Behavior_CreateObjectFromClass

var class<Object> NewObjectToCreate;
var Object NewObjectOuter;
var string NewObjectName;
var int NewObjectFlags;


protected event ApplyBehaviorToContext(Object ContextObject, out BehaviorKernelInfo KernelInfo, Object SelfObject, Object MyInstigatorObject, Object OtherEventParticipantObject, BehaviorParameters EventData)
{
    local Object CreatedObject;

    if (NewObjectToCreate != none && !ClassIsChildOf(NewObjectToCreate, class'Actor')) 
    {
        CreatedObject = new (NewObjectOuter, NewObjectName, NewObjectFlags) NewObjectToCreate;
    }

    Class'GearboxFramework.BehaviorKernel'.static.PublishObjectOutputVariable(KernelInfo, CreatedObject);
}

defaultproperties
{
    //Output[0] = Created Object (Object)
}
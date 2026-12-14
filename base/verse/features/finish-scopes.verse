using { /Verse.org/Simulation }

RunTransitiveFinish()<suspends> : int =
    var ParentSlot : int = 0
    var ChildSlot : int = 0
    sync:
        block:
            Sleep(0.01)
            set ParentSlot = 10
            sync:
                block:
                    Sleep(0.01)
                    set ChildSlot = 20
    # Reached only after both parent and nested child tasks complete.
    ParentSlot + ChildSlot

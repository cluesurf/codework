RunSpeculativeUpdate(ShouldCommit : logic) : int =
    var Total : int = 10
    if:
        set Total += 5
        # When ShouldCommit? fails, Verse rolls Total back to 10.
        ShouldCommit?
    Total

VerifyRollback() : tuple(int, int) =
    (RunSpeculativeUpdate(false), RunSpeculativeUpdate(true))

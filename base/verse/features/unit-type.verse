# tuple() is Verse's single-inhabitant unit type with unique value ().
RecordPing() : tuple() =
    ()

VerifyUnit() : logic =
    Done : tuple() = RecordPing()
    if (Done = ()) then true else false

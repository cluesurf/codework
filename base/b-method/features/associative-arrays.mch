MACHINE ScoreMap
VARIABLES scores
INVARIANT scores : STRING +-> NAT
INITIALISATION
  scores := { "ada" |-> 95, "lin" |-> 88, "sam" |-> 91 }
OPERATIONS
  val <-- updateAndRead =
  BEGIN
    scores := scores <+ { "lin" |-> 92 } ||
    val := (scores <+ { "lin" |-> 92 })("lin")
  END
END

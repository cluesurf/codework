MACHINE CounterWP
SETS REF
VARIABLES sel
INVARIANT sel : REF --> INT
INITIALISATION sel := REF * { 0 }
OPERATIONS
  // B weakest-precondition calculus discharges [inc_ref(r)](sel(r) = sel0(r) + 1)
  inc_ref(r) =
  PRE r : REF & sel(r) >= 0
  THEN
    sel(r) := sel(r) + 1
  END
END

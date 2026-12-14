---- MODULE StrongFairness ----
VARIABLES state, lock
vars == <<state, lock>>

Init == state = "idle" /\ lock = FALSE
ToggleLock == lock' = ~lock /\ UNCHANGED state
Enter == ~lock /\ state = "idle" /\ state' = "in_cs" /\ lock' = TRUE
Next == ToggleLock \/ Enter

Spec == Init /\ [][Next]_vars /\ SF_vars(Enter)
EventuallyEnters == <>(state = "in_cs")
====

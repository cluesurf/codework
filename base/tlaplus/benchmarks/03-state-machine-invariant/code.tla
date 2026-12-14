---- MODULE code ----
EXTENDS Naturals

Procs == {1, 2}
Other(p) == IF p = 1 THEN 2 ELSE 1

VARIABLES flag, turn, pc

vars == <<flag, turn, pc>>

Init ==
    /\ flag = [p \in Procs |-> FALSE]
    /\ turn = 1
    /\ pc = [p \in Procs |-> "idle"]

Request(p) ==
    /\ pc[p] = "idle"
    /\ flag' = [flag EXCEPT ![p] = TRUE]
    /\ turn' = Other(p)
    /\ pc' = [pc EXCEPT ![p] = "wait"]

EnterCS(p) ==
    /\ pc[p] = "wait"
    /\ (~flag[Other(p)] \/ turn = p)
    /\ pc' = [pc EXCEPT ![p] = "cs"]
    /\ UNCHANGED <<flag, turn>>

ExitCS(p) ==
    /\ pc[p] = "cs"
    /\ flag' = [flag EXCEPT ![p] = FALSE]
    /\ pc' = [pc EXCEPT ![p] = "idle"]
    /\ UNCHANGED turn

Next ==
    \E p \in Procs : Request(p) \/ EnterCS(p) \/ ExitCS(p)

Spec ==
    Init /\ [][Next]_vars

TypeOK ==
    /\ flag \in [Procs -> BOOLEAN]
    /\ turn \in Procs
    /\ pc \in [Procs -> {"idle", "wait", "cs"}]

MutualExclusion ==
    ~(pc[1] = "cs" /\ pc[2] = "cs")
====

---- MODULE code ----
EXTENDS Naturals, TLC

Other(p) == IF p = 1 THEN 2 ELSE 1

(* --algorithm PetersonMutex
variables
    flag = [p \in {1, 2} |-> FALSE],
    turn = 1;

fair process proc \in {1, 2}
begin
    Idle:
        while TRUE do
    SetFlag:
            flag[self] := TRUE;
    SetTurn:
            turn := Other(self);
    Wait:
            await ~flag[Other(self)] \/ turn = self;
    CS:
            assert ~(pc[1] = "CS" /\ pc[2] = "CS");
    Leave:
            flag[self] := FALSE;
        end while;
end process;
end algorithm; *)

TypeOK ==
    /\ flag \in [{1, 2} -> BOOLEAN]
    /\ turn \in {1, 2}

MutualExclusion ==
    ~(pc[1] = "CS" /\ pc[2] = "CS")
====

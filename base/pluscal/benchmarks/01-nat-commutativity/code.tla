---- MODULE code ----
EXTENDS Naturals, TLC

(* --algorithm NatCommutativity
variables
    a \in 0..6,
    b \in 0..6,
    rem = 0,
    sumAB = 0,
    sumBA = 0,
    sumZero = 0,
    done = FALSE;

begin
    InitAB:
        rem := a;
        sumAB := b;
    LoopAB:
        while rem > 0 do
            sumAB := sumAB + 1;
            rem := rem - 1;
        end while;
    InitBA:
        rem := b;
        sumBA := a;
    LoopBA:
        while rem > 0 do
            sumBA := sumBA + 1;
            rem := rem - 1;
        end while;
    InitZero:
        rem := a;
        sumZero := 0;
    LoopZero:
        while rem > 0 do
            sumZero := sumZero + 1;
            rem := rem - 1;
        end while;
    Finish:
        done := TRUE;
        assert sumAB = sumBA /\ sumZero = a;
end algorithm; *)

CommutativityInvariant ==
    done => (sumAB = sumBA /\ sumZero = a)
====

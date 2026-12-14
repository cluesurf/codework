// FAUST evaluates combinational signal dependencies within the same synchronous tick.
// Branch A emits `ready = 1` at tick 0; Branch B reacts instantaneously with `done = 1`.
branchA = 1 - 1';
branchB(readySignal) = readySignal > 0;

instantTick = (ready, done)
with {
    ready = branchA;
    done = branchB(ready);
};

// Tick 0 outputs (1, 1) -> { ready = 1, done = 1 } in the exact same instant
process = instantTick;

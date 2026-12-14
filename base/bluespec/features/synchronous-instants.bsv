module mkSynchronousInstant(Empty);
    PulseWire ready <- mkPulseWire;
    PulseWire done <- mkPulseWire;

    rule branchA;
        ready.send();
    endrule

    rule branchB (ready);
        done.send(); // fires in the exact same clock instant as ready
    endrule
endmodule

import Vector::*;

module mkClockedSampler(Empty);
    Vector#(4, UInt#(16)) data = cons(10, cons(20, cons(30, cons(40, nil))));
    Vector#(4, Bool) mask = cons(True, cons(False, cons(True, cons(False, nil))));
    Reg#(UInt#(2)) idx <- mkReg(0);
    Reg#(UInt#(16)) held <- mkReg(0);

    rule sampleOnMask;
        if (mask[idx])
            held <= data[idx]; // captures 10 then 30; holds last sampled value
        idx <= idx + 1;
    endrule
endmodule

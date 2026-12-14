module mkSwapRegs(Empty);
    Reg#(UInt#(8)) a <- mkReg(1);
    Reg#(UInt#(8)) b <- mkReg(2);

    rule swapOnClockEdge;
        a <= b;
        b <= a; // both RHS read before commit -> (a, b) becomes (2, 1)
    endrule
endmodule

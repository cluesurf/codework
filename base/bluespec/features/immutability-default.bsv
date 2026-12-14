module mkImmutabilityDemo(Empty);
    let base = 10;       // immutable let binding by default
    let next = base + 5; // 15
    Reg#(Int#(32)) counter <- mkReg(0);

    rule increment (counter < 2);
        counter <= counter + 1;
    endrule
endmodule

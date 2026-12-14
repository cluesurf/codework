module mkWatchValue(Empty);
    Reg#(Maybe#(Int#(32))) x <- mkReg(tagged Invalid);
    Reg#(Int#(32)) log <- mkReg(0);
    Reg#(Bool) logged <- mkReg(False);

    rule watchValue (x matches tagged Valid .v &&& !logged);
        log <= v;
        logged <= True;
    endrule

    rule bindValue (!isValid(x));
        x <= tagged Valid 42;
    endrule
endmodule

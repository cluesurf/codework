import Vector::*;

interface ShiftReg#(numeric type stages, numeric type width);
    method Action push(Bit#(width) x);
    method Bit#(width) out();
endinterface

module mkShiftRegister(ShiftReg#(stages, width)) provisos (Add#(1, k, stages));
    Vector#(stages, Reg#(Bit#(width))) regs <- replicateM(mkReg(0));
    method Action push(Bit#(width) x);
        regs[0] <= x;
        for (Integer i = 1; i < valueOf(stages); i = i + 1)
            regs[i] <= regs[i - 1];
    endmethod
    method Bit#(width) out() = regs[valueOf(stages) - 1];
endmodule

(* synthesize *)
module mkShiftReg3x8(ShiftReg#(3, 8));
    ShiftReg#(3, 8) sr <- mkShiftRegister;
    return sr;
endmodule

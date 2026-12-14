import Vector::*;

function UInt#(16) sumSlice(Vector#(3, UInt#(16)) slice);
    return foldr(\+ , 0, slice);
endfunction

module mkSafeBuffer(Empty);
    Vector#(4, Reg#(UInt#(16))) buf <- replicateM(mkReg(10));
    rule sumThenUpdate;
        Vector#(3, UInt#(16)) view = take(readVReg(buf));
        buf[0] <= sumSlice(view); // static registers, zero heap/GC, atomic updates
    endrule
endmodule

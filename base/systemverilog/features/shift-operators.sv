// SystemVerilog uses >>> for signed arithmetic right shift and >> for logical right shift.
module shift_operators;
    initial begin
        automatic int left_shifted = 3 << 2;
        automatic int signed neg_sixteen = -16;
        automatic int signed arithmetic_right = neg_sixteen >>> 2;
        automatic int unsigned logical_right = neg_sixteen >> 2;
        $display("left=%0d arith_right=%0d logical_right=%0d",
                 left_shifted, arithmetic_right, logical_right);
    end
endmodule

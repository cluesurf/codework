module shift_demo;
    reg signed [31:0] neg_val;
    reg [31:0]        left_res;
    reg signed [31:0] arith_right;
    reg [31:0]        logic_right;

    initial begin
        neg_val     = -32'sd16;
        left_res    = 32'd3 << 2;     // 12
        arith_right = neg_val >>> 2;  // -4
        logic_right = neg_val >> 2;   // 1073741820
        $display("%0d %0d %0d", left_res, arith_right, logic_right);
    end
endmodule

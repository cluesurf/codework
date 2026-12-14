module bitwise_demo;
    localparam [3:0] MASK_A = 4'b1100;
    localparam [3:0] MASK_B = 4'b1010;

    wire [3:0] bit_and = MASK_A & MASK_B; // 4'b1000 (8)
    wire [3:0] bit_or  = MASK_A | MASK_B; // 4'b1110 (14)
    wire [3:0] bit_xor = MASK_A ^ MASK_B; // 4'b0110 (6)
    wire [3:0] bit_not = ~MASK_A;         // 4'b0011 (3)

    initial begin
        #1;
        $display("%0d %0d %0d %0d", bit_and, bit_or, bit_xor, bit_not);
    end
endmodule

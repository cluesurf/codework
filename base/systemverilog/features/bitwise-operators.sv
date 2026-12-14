module bitwise_operators;
    initial begin
        automatic logic [3:0] mask_a = 4'b1100;
        automatic logic [3:0] mask_b = 4'b1010;
        automatic logic [3:0] and_bits = mask_a & mask_b;
        automatic logic [3:0] or_bits = mask_a | mask_b;
        automatic logic [3:0] xor_bits = mask_a ^ mask_b;
        automatic logic [3:0] not_bits = ~mask_a;
        $display("and=%0d or=%0d xor=%0d not=%0d",
                 and_bits, or_bits, xor_bits, not_bits);
    end
endmodule

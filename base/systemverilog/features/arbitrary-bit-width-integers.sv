module arbitrary_bit_width_integers;
    typedef bit [4:0] u5_t;
    typedef bit signed [11:0] i12_t;

    initial begin
        automatic u5_t sum_u5 = 5'd12 + 5'd7;
        automatic i12_t sum_i12 = 12'sd1000 + 12'sd1000;
        bit carry;
        u5_t wrapped;
        {carry, wrapped} = 5'd31 + 5'd1;
        $display("u5=%0d i12=%0d wrapped=%0d overflow=%0b",
                 sum_u5, sum_i12, wrapped, carry);
    end
endmodule

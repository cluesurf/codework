module arbitrary_widths;
    reg [4:0]         u5_a = 5'd12;
    reg [4:0]         u5_b = 5'd7;
    reg [4:0]         u5_sum;
    reg [4:0]         u5_wrap;
    reg               carry;
    reg signed [11:0] i12_min = -12'sd2048;

    initial begin
        u5_sum           = u5_a + u5_b;
        {carry, u5_wrap} = 5'd31 + 5'd1;
        $display("sum=%0d wrap=%0d ovf=%0b min=%0d", u5_sum, u5_wrap, carry, i12_min);
    end
endmodule

module fixed_width_demo;
    reg signed [7:0]  small_val = 8'sd127;
    reg [15:0]        port      = 16'd65535;
    reg signed [63:0] counter   = 64'sd1000000000000;

    initial begin
        $display("small=%0d (1B) port=%0d (2B) counter=%0d (8B)",
                 small_val, port, counter);
    end
endmodule

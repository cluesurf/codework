module separator_demo;
    localparam integer ONE_MILLION = 32'd1_000_000;
    localparam [31:0]  MASK        = 32'h000F_4240;

    initial begin
        $display("equal=%0b value=%0d", (ONE_MILLION == 1000000), ONE_MILLION);
        $display("hex_match=%0b", (MASK == ONE_MILLION));
    end
endmodule

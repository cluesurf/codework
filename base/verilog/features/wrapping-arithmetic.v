module wrapping_demo;
    wire [7:0] wrapped_add = 8'd250 + 8'd10; // 4 (mod 256)
    wire [7:0] wrapped_sub = 8'd2   - 8'd5;  // 253 (mod 256)

    initial begin
        #1;
        $display("add=%0d sub=%0d", wrapped_add, wrapped_sub);
    end
endmodule

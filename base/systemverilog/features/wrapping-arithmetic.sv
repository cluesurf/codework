module wrapping_arithmetic;
    function automatic byte unsigned wrapping_add(byte unsigned a, byte unsigned b);
        return a + b;
    endfunction

    function automatic byte unsigned wrapping_sub(byte unsigned a, byte unsigned b);
        return a - b;
    endfunction

    initial begin
        $display("add=%0d sub=%0d",
                 wrapping_add(8'd250, 8'd10),
                 wrapping_sub(8'd2, 8'd5));
    end
endmodule

module radix_demo;
    localparam [7:0] FROM_BIN = 8'b00101010;
    localparam [7:0] FROM_OCT = 8'o52;
    localparam [7:0] FROM_HEX = 8'h2A;
    localparam [7:0] FROM_DEC = 8'd42;

    wire all_equal = (FROM_BIN == FROM_OCT) &&
                     (FROM_OCT == FROM_HEX) &&
                     (FROM_HEX == FROM_DEC);

    initial begin
        $display("equal=%0b value=%0d", all_equal, FROM_HEX); // 1, 42
    end
endmodule

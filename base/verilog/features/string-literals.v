module string_literal_demo;
    reg [8*16-1:0] greeting;

    initial begin
        greeting = "Hello, \"world\"\n";
        $write("%0s", greeting);
        $display("ends_with_lf=%0b", (greeting[7:0] == 8'h0a));
    end
endmodule

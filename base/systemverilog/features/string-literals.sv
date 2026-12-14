module string_literals;
    initial begin
        automatic string greeting = "Hello, \"world\"\n";
        $display("length=%0d ends_with_lf=%0b",
                 greeting.len(),
                 greeting.getc(greeting.len() - 1) == 8'h0A);
    end
endmodule

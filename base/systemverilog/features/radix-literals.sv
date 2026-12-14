module radix_literals;
    initial begin
        automatic int binary_value = 8'b101010;
        automatic int octal_value = 8'o52;
        automatic int hex_value = 8'h2A;
        automatic bit all_equal = (binary_value == 42) && (octal_value == 42) && (hex_value == 42);
        $display("bin=%0d oct=%0d hex=%0d equal=%0b",
                 binary_value, octal_value, hex_value, all_equal);
    end
endmodule

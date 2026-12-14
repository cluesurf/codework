module format_demo;
    reg [15:0] label;
    real       value;

    initial begin
        label = "pi";
        value = 3.14159;
        $display("%-6s %.2f", label, value); // pi     3.14
    end
endmodule

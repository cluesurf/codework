module format_specifiers;
    function automatic string format_row(string label, real value);
        return $sformatf("%-6s=%0.2f", label, value);
    endfunction

    initial begin
        automatic string row_pi = format_row("pi", 3.14159);
        automatic string row_e = format_row("e", 2.71828);
        $display("%s", row_pi);
        $display("%s", row_e);
    end
endmodule

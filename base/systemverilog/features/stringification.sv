`define SHOW_EXPR(expr) $sformatf("%s = %0d", `"expr`", (expr))

module stringification;
    initial begin
        $display("%s", `SHOW_EXPR(2 + 3));
        $display("%s", `SHOW_EXPR(4 * 5));
    end
endmodule

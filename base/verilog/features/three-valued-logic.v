module four_valued_logic;
    reg eq_x, and_false, or_true;
    reg [7:0] ada_bonus = 8'd10;
    reg [7:0] ben_bonus = 8'hxx;

    initial begin
        eq_x      = (1'bx == 1'bx);   // x (unknown)
        and_false = (1'bx && 1'b0);   // 0
        or_true   = (1'bx || 1'b1);   // 1
        $display("eq=%b and=%b or=%b", eq_x, and_false, or_true);
        if (ben_bonus != 8'd10)
            $display("Ben included");
        else
            $display("Ben excluded (unknown)");
    end
endmodule

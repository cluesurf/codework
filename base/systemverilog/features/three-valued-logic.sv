module three_valued_logic;
    typedef struct {
        string      name;
        logic [7:0] bonus;
    } row_t;

    initial begin
        automatic logic unknown_eq = (1'bx == 1'bx);
        automatic logic unknown_and_false = (1'bx && 1'b0);
        automatic logic unknown_or_true = (1'bx || 1'b1);
        automatic row_t rows[2] = '{'{"Ada", 8'd10}, '{"Ben", 8'hxx}};
        string matched[$];
        foreach (rows[index]) begin
            if (rows[index].bonus != 8'd10) begin
                matched.push_back(rows[index].name);
            end
        end
        $display("eq=%b and_f=%b or_t=%b filtered=%p",
                 unknown_eq, unknown_and_false, unknown_or_true, matched);
    end
endmodule

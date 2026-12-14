// In IEEE 1800 SystemVerilog, ** is left-associative and unary minus
// has higher precedence than ** (so -2 ** 2 evaluates as (-2) ** 2).
module exponentiation_operator;
    initial begin
        automatic int left_grouped = 2 ** 3 ** 2;
        automatic int right_grouped = 2 ** (3 ** 2);
        automatic int unary_first = -2 ** 2;
        automatic int negated_power = -(2 ** 2);
        automatic int three_to_fourth = 3 ** 4;
        $display("left=%0d right=%0d unary=%0d neg=%0d pow=%0d",
                 left_grouped, right_grouped, unary_first, negated_power, three_to_fourth);
    end
endmodule

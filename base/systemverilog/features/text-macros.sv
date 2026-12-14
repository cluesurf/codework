`define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

module text_macros;
    initial begin
        automatic int first = `MAX_VALUE(10, 25);
        automatic int second = `MAX_VALUE(3 + 4, 6);
        $display("%0d %0d", first, second);
    end
endmodule

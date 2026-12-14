`define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

module macro_demo;
    integer first;
    integer second;

    initial begin
        first  = `MAX_VALUE(10, 25);
        second = `MAX_VALUE(3 + 4, 6);
        $display("%0d %0d", first, second); // 25 7
    end
endmodule

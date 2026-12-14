// SystemVerilog applies built-in operators (%, ==, inside) in infix position;
// user-defined predicates use function calls or receiver methods.
module infix_application;
    class Factor;
        int divisor;

        function new(int value);
            divisor = value;
        endfunction

        function bit divides(int dividend);
            return (divisor != 0) && ((dividend % divisor) == 0);
        endfunction
    endclass

    function automatic bit divides(int a, int b);
        return (a != 0) && ((b % a) == 0);
    endfunction

    initial begin
        automatic Factor three = new(3);
        automatic Factor five = new(5);
        $display("3 divides 12: %0b (%0b)", three.divides(12), divides(3, 12));
        $display("5 divides 12: %0b (%0b)", five.divides(12), divides(5, 12));
    end
endmodule

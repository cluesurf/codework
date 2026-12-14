module const_generics;
    class FixedVec #(type T = int, int N = 1);
        T elements[N];

        function new(input T initial_values[N]);
            assert (N > 0) else $fatal(1, "FixedVec requires N > 0");
            elements = initial_values;
        endfunction

        function int length();
            return N;
        endfunction

        function T head();
            return elements[0];
        endfunction
    endclass

    initial begin
        automatic FixedVec #(int, 3) vector = new('{1, 2, 3});
        $display("len=%0d head=%0d", vector.length(), vector.head());
    end
endmodule

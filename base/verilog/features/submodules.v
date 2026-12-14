module math;
    function integer square(input integer x);
        square = x * x;
    endfunction
endmodule

module math_test;
    math u_math();
    initial begin
        $display("square(6)=%0d", u_math.square(6)); // 36
    end
endmodule

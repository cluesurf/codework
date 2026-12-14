module divisibility;
    function reg divides(input integer a, input integer b);
        begin
            // Binary modulo and equality operators applied in infix position
            divides = (b % a) == 0;
        end
    endfunction

    reg result;
    initial begin
        result = divides(3, 12);
        $display("%0b", result); // 1
    end
endmodule

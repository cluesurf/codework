module static_typing;
    function automatic int line_total(input int unit_price, input int quantity);
        return unit_price * quantity;
    endfunction

    initial begin
        automatic int total = line_total(15, 3);
        $display("line_total = %0d", total);
    end
endmodule

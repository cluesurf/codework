module pricing;
    function integer line_total(
        input integer unit_price,
        input integer quantity
    );
        begin
            line_total = unit_price * quantity;
        end
    endfunction

    integer total;
    initial begin
        total = line_total(15, 3);
        $display("%0d", total); // 45
    end
endmodule

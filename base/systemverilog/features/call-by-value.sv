module call_by_value;
    function automatic int add_ten_locally(input int amount);
        amount = amount + 10;
        return amount;
    endfunction

    initial begin
        automatic int price = 50;
        automatic int updated = add_ten_locally(price);
        $display("returned=%0d caller_price=%0d", updated, price);
    end
endmodule

module call_by_value_demo;
    function integer add_ten_locally(input integer amount);
        begin
            amount          = amount + 10;
            add_ten_locally = amount;
        end
    endfunction

    integer price;
    integer adjusted;
    initial begin
        price    = 50;
        adjusted = add_ten_locally(price);
        $display("adjusted=%0d price=%0d", adjusted, price); // 60, 50
    end
endmodule

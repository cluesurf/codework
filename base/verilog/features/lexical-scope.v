module lexical_scope_demo;
    integer base = 10;

    function integer add_base(input integer x);
        begin
            add_base = x + base;
        end
    endfunction

    initial begin : caller
        integer base;
        integer result;
        base   = 100;
        result = add_base(5);
        $display("%0d", result); // 15
    end
endmodule

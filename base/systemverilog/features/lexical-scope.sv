module lexical_scope;
    int base = 10;

    function automatic int add_base(int x);
        return x + base;
    endfunction

    function automatic int call_with_local_base();
        int base = 100;
        return add_base(5);
    endfunction

    initial begin
        $display("%0d", call_with_local_base());
    end
endmodule

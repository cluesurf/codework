module call_by_reference;
    task automatic swap_values(ref int left, ref int right);
        int saved = left;
        left = right;
        right = saved;
    endtask

    initial begin
        automatic int alpha = 10;
        automatic int beta = 25;
        swap_values(alpha, beta);
        $display("alpha=%0d beta=%0d", alpha, beta);
    end
endmodule

module block_scope;
    initial begin
        automatic int total = 10;
        automatic int inner_total = 0;
        begin
            automatic int total = 25;
            inner_total = total;
        end
        $display("(%0d, %0d)", inner_total, total);
    end
endmodule

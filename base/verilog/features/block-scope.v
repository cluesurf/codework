module block_scope_demo;
    integer total;
    integer inner_total;

    initial begin
        total = 10;
        begin : inner
            integer total;
            total       = 25;
            inner_total = total;
        end
        $display("inner=%0d outer=%0d", inner_total, total); // 25, 10
    end
endmodule

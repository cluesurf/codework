module parallel_loops;
    task automatic parallel_square(input int xs[], output int ys[]);
        ys = new[xs.size()];
        for (int index = 0; index < xs.size(); index++) begin
            automatic int lane = index;
            fork
                ys[lane] = xs[lane] * xs[lane];
            join_none
        end
        wait fork;
    endtask

    initial begin
        int squared[];
        int empty_result[];
        parallel_square('{1, 2, 3, 4, 5, 6}, squared);
        parallel_square('{}, empty_result);
        $display("squared=%p empty=%p", squared, empty_result);
    end
endmodule

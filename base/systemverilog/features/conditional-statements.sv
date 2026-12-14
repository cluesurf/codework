module conditional_statements;
    task automatic record_sign(input int n, ref string entries[$]);
        if (n > 0) begin
            entries.push_back("pos");
        end else if (n == 0) begin
            entries.push_back("zero");
        end else begin
            entries.push_back("neg");
        end
    endtask

    initial begin
        string entries[$];
        record_sign(4, entries);
        record_sign(0, entries);
        record_sign(-9, entries);
        $display("%p", entries);
    end
endmodule

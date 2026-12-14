module synchronous_instant_demo;
    event ready;
    reg   done = 1'b0;

    initial begin
        fork
            begin
                -> ready;
            end
            begin
                @(ready);
                done = 1'b1;
                $display("t=%0t done=%0b", $time, done); // t=0 done=1
            end
        join
    end
endmodule

module synchronous_instants;
    logic ready = 1'b0;
    logic done = 1'b0;
    event ready_event;
    event done_event;

    initial begin
        fork
            begin
                ready = 1'b1;
                -> ready_event;
            end
            begin
                wait (ready_event.triggered);
                done = 1'b1;
                -> done_event;
            end
        join
        $display("t=%0t ready=%0b done=%0b", $time, ready, done);
    end
endmodule

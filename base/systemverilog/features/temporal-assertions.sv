module temporal_assertions;
    logic clock = 1'b0;
    logic req = 1'b0;
    logic ack = 1'b0;

    property req_ack_two_cycles;
        @(posedge clock) req |-> ##2 ack;
    endproperty

    assert property (req_ack_two_cycles)
        else $error("ack missing 2 cycles after req");

    task automatic step_cycle(logic next_req, logic next_ack);
        req = next_req;
        ack = next_ack;
        #5 clock = 1'b1;
        #5 clock = 1'b0;
    endtask

    initial begin
        // Passing trace: req=[1,0,0], ack=[0,0,1]
        step_cycle(1'b1, 1'b0);
        step_cycle(1'b0, 1'b0);
        step_cycle(1'b0, 1'b1);
        // Failing trace: req=[1,0,0], ack=[0,0,0] triggers assertion error
        step_cycle(1'b1, 1'b0);
        step_cycle(1'b0, 1'b0);
        step_cycle(1'b0, 1'b0);
    end
endmodule

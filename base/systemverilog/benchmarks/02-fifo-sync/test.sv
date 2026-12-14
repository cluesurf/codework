`timescale 1ns/1ps

module testbench;
    localparam int unsigned DATA_WIDTH = 32;
    localparam int unsigned DEPTH_LOG2 = 3;
    localparam int unsigned DEPTH = 1 << DEPTH_LOG2;

    logic                  clock;
    logic                  reset;
    logic                  push;
    logic [DATA_WIDTH-1:0] write_data;
    logic                  pop;
    logic [DATA_WIDTH-1:0] read_data;
    logic                  full;
    logic                  empty;
    logic [DEPTH_LOG2:0]   occupancy;

    fifo_sync #(
        .DATA_WIDTH (DATA_WIDTH),
        .DEPTH_LOG2 (DEPTH_LOG2)
    ) dut (
        .clock      (clock),
        .reset      (reset),
        .push       (push),
        .write_data (write_data),
        .pop        (pop),
        .read_data  (read_data),
        .full       (full),
        .empty      (empty),
        .occupancy  (occupancy)
    );

    initial clock = 1'b0;
    always #5 clock = ~clock;

    initial begin
        reset = 1'b1;
        push = 1'b0;
        pop = 1'b0;
        write_data = '0;
        repeat (2) @(posedge clock);
        reset = 1'b0;
        #1;
        assert (empty && !full && occupancy == 0)
            else $fatal(1, "FAIL expected empty FIFO after reset");

        for (int unsigned i = 0; i < DEPTH; ++i) begin
            push = 1'b1;
            write_data = 32'h2000_0000 + i;
            @(posedge clock);
            #1;
        end
        push = 1'b0;
        assert (full && !empty && occupancy == DEPTH)
            else $fatal(1, "FAIL expected full FIFO occupancy=%0d", occupancy);

        push = 1'b1;
        write_data = 32'hBAD0_0000;
        @(posedge clock);
        #1;
        push = 1'b0;
        assert (occupancy == DEPTH)
            else $fatal(1, "FAIL push while full modified occupancy");

        for (int unsigned i = 0; i < DEPTH; ++i) begin
            pop = 1'b1;
            @(posedge clock);
            #1;
            assert (read_data == (32'h2000_0000 + i))
                else $fatal(1, "FAIL mismatch at %0d got=%h", i, read_data);
        end
        pop = 1'b0;
        assert (empty && !full && occupancy == 0)
            else $fatal(1, "FAIL expected empty FIFO after drain");

        $display("PASS fifo_sync depth=%0d", DEPTH);
        $finish;
    end
endmodule

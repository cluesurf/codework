`timescale 1ns/1ps

module testbench;
    localparam DATA_WIDTH = 32;
    localparam DEPTH_LOG2 = 3;
    localparam DEPTH = (1 << DEPTH_LOG2);

    reg                   clock;
    reg                   reset;
    reg                   push;
    reg  [DATA_WIDTH-1:0] write_data;
    reg                   pop;
    wire [DATA_WIDTH-1:0] read_data;
    wire                  full;
    wire                  empty;
    wire [DEPTH_LOG2:0]   occupancy;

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

    integer i;

    initial clock = 1'b0;
    always #5 clock = ~clock;

    initial begin
        reset = 1'b1;
        push = 1'b0;
        pop = 1'b0;
        write_data = 32'd0;
        @(posedge clock);
        @(posedge clock);
        reset = 1'b0;
        #1;
        if (!empty || full || occupancy !== 0) begin
            $display("FAIL expected empty FIFO after reset");
            $finish_and_return(1);
        end

        for (i = 0; i < DEPTH; i = i + 1) begin
            push = 1'b1;
            write_data = 32'h1000_0000 + i;
            @(posedge clock);
            #1;
        end
        push = 1'b0;
        if (!full || empty || occupancy !== DEPTH) begin
            $display("FAIL expected full FIFO occupancy=%0d", occupancy);
            $finish_and_return(1);
        end

        // Push while full must be ignored
        push = 1'b1;
        write_data = 32'hDEAD_BEEF;
        @(posedge clock);
        #1;
        push = 1'b0;
        if (occupancy !== DEPTH) begin
            $display("FAIL overflow altered occupancy");
            $finish_and_return(1);
        end

        for (i = 0; i < DEPTH; i = i + 1) begin
            pop = 1'b1;
            @(posedge clock);
            #1;
            if (read_data !== (32'h1000_0000 + i)) begin
                $display("FAIL mismatch at %0d got=%h", i, read_data);
                $finish_and_return(1);
            end
        end
        pop = 1'b0;
        if (!empty || full || occupancy !== 0) begin
            $display("FAIL expected empty FIFO after draining");
            $finish_and_return(1);
        end

        $display("PASS fifo_sync depth=%0d", DEPTH);
        $finish;
    end
endmodule

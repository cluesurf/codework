module fifo_sync #(
    parameter int unsigned DATA_WIDTH = 32,
    parameter int unsigned DEPTH_LOG2 = 4
) (
    input  logic                  clock,
    input  logic                  reset,
    input  logic                  push,
    input  logic [DATA_WIDTH-1:0] write_data,
    input  logic                  pop,
    output logic [DATA_WIDTH-1:0] read_data,
    output logic                  full,
    output logic                  empty,
    output logic [DEPTH_LOG2:0]   occupancy
);
    localparam int unsigned DEPTH = 1 << DEPTH_LOG2;

    logic [DATA_WIDTH-1:0] storage [0:DEPTH-1];
    logic [DEPTH_LOG2:0]   write_pointer;
    logic [DEPTH_LOG2:0]   read_pointer;
    logic                  do_push;
    logic                  do_pop;

    always_comb begin
        empty     = (write_pointer == read_pointer);
        full      = (write_pointer[DEPTH_LOG2] != read_pointer[DEPTH_LOG2]) &&
                    (write_pointer[DEPTH_LOG2-1:0] == read_pointer[DEPTH_LOG2-1:0]);
        occupancy = write_pointer - read_pointer;
        do_push   = push && !full;
        do_pop    = pop  && !empty;
    end

    always_ff @(posedge clock) begin
        if (reset) begin
            write_pointer <= '0;
            read_pointer  <= '0;
            read_data     <= '0;
        end else begin
            if (do_push) begin
                storage[write_pointer[DEPTH_LOG2-1:0]] <= write_data;
                write_pointer <= write_pointer + 1'b1;
            end
            if (do_pop) begin
                read_data <= storage[read_pointer[DEPTH_LOG2-1:0]];
                read_pointer <= read_pointer + 1'b1;
            end
        end
    end
endmodule

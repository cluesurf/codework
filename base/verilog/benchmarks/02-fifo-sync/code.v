module fifo_sync #(
    parameter DATA_WIDTH = 32,
    parameter DEPTH_LOG2 = 4
) (
    input  wire                  clock,
    input  wire                  reset,
    input  wire                  push,
    input  wire [DATA_WIDTH-1:0] write_data,
    input  wire                  pop,
    output reg  [DATA_WIDTH-1:0] read_data,
    output wire                  full,
    output wire                  empty,
    output wire [DEPTH_LOG2:0]   occupancy
);
    localparam DEPTH = (1 << DEPTH_LOG2);

    reg [DATA_WIDTH-1:0] storage [0:DEPTH-1];
    reg [DEPTH_LOG2:0]   write_pointer;
    reg [DEPTH_LOG2:0]   read_pointer;

    wire do_push = push && !full;
    wire do_pop  = pop  && !empty;

    assign empty = (write_pointer == read_pointer);
    assign full  = (write_pointer[DEPTH_LOG2] != read_pointer[DEPTH_LOG2]) &&
                   (write_pointer[DEPTH_LOG2-1:0] == read_pointer[DEPTH_LOG2-1:0]);
    assign occupancy = write_pointer - read_pointer;

    always @(posedge clock) begin
        if (reset) begin
            write_pointer <= {(DEPTH_LOG2+1){1'b0}};
            read_pointer  <= {(DEPTH_LOG2+1){1'b0}};
            read_data     <= {DATA_WIDTH{1'b0}};
        end else begin
            if (do_push) begin
                storage[write_pointer[DEPTH_LOG2-1:0]] <= write_data;
                write_pointer <= write_pointer + {{DEPTH_LOG2{1'b0}}, 1'b1};
            end
            if (do_pop) begin
                read_data <= storage[read_pointer[DEPTH_LOG2-1:0]];
                read_pointer <= read_pointer + {{DEPTH_LOG2{1'b0}}, 1'b1};
            end
        end
    end
endmodule

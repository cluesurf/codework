module shift_register #(
    parameter int STAGES = 3,
    parameter int WIDTH  = 8
) (
    input  logic             clock,
    input  logic             reset,
    input  logic [WIDTH-1:0] data_in,
    output logic [WIDTH-1:0] data_out
);
    logic [WIDTH-1:0] chain [0:STAGES];
    assign chain[0] = data_in;

    genvar stage;
    generate
        for (stage = 0; stage < STAGES; stage++) begin : stage_reg
            always_ff @(posedge clock) begin
                if (reset) chain[stage + 1] <= '0;
                else       chain[stage + 1] <= chain[stage];
            end
        end
    endgenerate

    assign data_out = chain[STAGES];
endmodule

module hardware_elaboration;
    logic clock = 1'b0;
    logic reset = 1'b0;
    logic [7:0] data_in = 8'hA5;
    logic [7:0] data_out;

    shift_register #(.STAGES(3), .WIDTH(8)) dut (
        .clock(clock),
        .reset(reset),
        .data_in(data_in),
        .data_out(data_out)
    );
endmodule

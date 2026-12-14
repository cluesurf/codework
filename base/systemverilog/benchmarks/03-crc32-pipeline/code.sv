module crc32_pipeline (
    input  logic        clock,
    input  logic        reset,
    input  logic        valid,
    input  logic [7:0]  data_byte,
    output logic [31:0] crc_out
);
    localparam logic [31:0] POLY_REFLECTED = 32'hEDB8_8320;

    logic [31:0] crc_state;

    function automatic logic [31:0] crc32_step(
        input logic [31:0] current_state,
        input logic [7:0]  byte_in
    );
        logic [31:0] next_state;
        next_state = current_state ^ {24'd0, byte_in};
        for (int bit_index = 0; bit_index < 8; ++bit_index) begin
            if (next_state[0]) begin
                next_state = (next_state >> 1) ^ POLY_REFLECTED;
            end else begin
                next_state = next_state >> 1;
            end
        end
        return next_state;
    endfunction

    always_ff @(posedge clock) begin
        if (reset) begin
            crc_state <= 32'hFFFF_FFFF;
        end else if (valid) begin
            crc_state <= crc32_step(crc_state, data_byte);
        end
    end

    always_comb begin
        crc_out = ~crc_state;
    end
endmodule

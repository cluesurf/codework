module crc32_pipeline (
    input  wire        clock,
    input  wire        reset,
    input  wire        valid,
    input  wire [7:0]  data_byte,
    output wire [31:0] crc_out
);
    localparam [31:0] POLY_REFLECTED = 32'hEDB8_8320;

    reg [31:0] crc_state;

    function [31:0] crc32_step;
        input [31:0] current_state;
        input [7:0]  byte_in;
        reg   [31:0] next_state;
        integer      bit_index;
        begin
            next_state = current_state ^ {24'd0, byte_in};
            for (bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin
                if (next_state[0]) begin
                    next_state = (next_state >> 1) ^ POLY_REFLECTED;
                end else begin
                    next_state = next_state >> 1;
                end
            end
            crc32_step = next_state;
        end
    endfunction

    always @(posedge clock) begin
        if (reset) begin
            crc_state <= 32'hFFFF_FFFF;
        end else if (valid) begin
            crc_state <= crc32_step(crc_state, data_byte);
        end
    end

    assign crc_out = ~crc_state;
endmodule

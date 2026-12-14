module bit_fields;
    typedef struct packed {
        logic [2:0] version;
        logic [1:0] priority_level;
        logic       active;
    } packet_flags_t;

    initial begin
        automatic packet_flags_t flags = '{version: 3'd5, priority_level: 2'd3, active: 1'b1};
        $display("(%0d, %0d, %0d) bits=%0d",
                 flags.version, flags.priority_level, flags.active, $bits(flags));
    end
endmodule

module packed_records;
    typedef struct {
        byte unsigned tag;
        int unsigned  id;
    } header_t;

    typedef struct packed {
        byte unsigned tag;
        int unsigned  id;
    } packed_header_t;

    initial begin
        automatic header_t unpacked_header = '{tag: 8'hAA, id: 32'h0102_0304};
        automatic packed_header_t packed_header = '{tag: 8'hAA, id: 32'h0102_0304};
        automatic logic [39:0] wire_bits = packed_header;
        $display("unpacked_tag=%h packed_bytes=%0d wire=%h",
                 unpacked_header.tag, $bits(packed_header) / 8, wire_bits);
    end
endmodule

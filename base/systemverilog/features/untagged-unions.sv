module untagged_unions;
    typedef union {
        shortreal    f;
        int unsigned bits;
    } float_bits_t;

    initial begin
        float_bits_t overlay;
        overlay.f = 1.0;
        $display("bits=0x%08X bytes=%0d", overlay.bits, $bits(overlay.bits) / 8);
    end
endmodule

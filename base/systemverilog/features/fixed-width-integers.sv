module fixed_width_integers;
    initial begin
        automatic byte small_value = 8'sd127;
        automatic shortint unsigned port = 16'd65535;
        automatic longint counter = 64'sd1_000_000_000_000;
        $display("int8=%0d (%0dB) uint16=%0d (%0dB) int64=%0d (%0dB)",
                 small_value, $bits(small_value) / 8,
                 port, $bits(port) / 8,
                 counter, $bits(counter) / 8);
    end
endmodule

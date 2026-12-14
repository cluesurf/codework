module constrained_randomization;
    class Packet;
        rand int unsigned length;

        constraint valid_length {
            length inside {[8:64]};
            (length % 4) == 0;
        }
    endclass

    initial begin
        Packet packet;
        packet = new();
        packet.srandom(42);
        for (int index = 0; index < 5; index++) begin
            assert (packet.randomize()) else $fatal(1, "randomization failed");
            assert (packet.length >= 8 && packet.length <= 64 && (packet.length % 4) == 0)
                else $fatal(1, "constraint violated");
            $display("packet[%0d].length = %0d", index, packet.length);
        end
    end
endmodule

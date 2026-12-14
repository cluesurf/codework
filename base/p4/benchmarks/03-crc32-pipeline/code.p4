#include <core.p4>
#include <v1model.p4>

header crc_frame_t {
    bit<1>  reset_strobe;
    bit<1>  valid_strobe;
    bit<6>  padding;
    bit<32> payload_word;
    bit<32> digest;
}

control Crc32Pipeline(inout crc_frame_t frame) {
    register<bit<32>>(1) accumulator;

    apply {
        bit<32> state = 32w0;
        if (frame.reset_strobe == 1w0) {
            accumulator.read(state, 32w0);
        }

        if (frame.valid_strobe == 1w1) {
            bit<32> next_digest;
            hash(
                next_digest,
                HashAlgorithm.crc32,
                32w0,
                { state, frame.payload_word },
                32w0xffffffff
            );
            state = next_digest;
        }

        accumulator.write(32w0, state);
        frame.digest = state;
    }
}

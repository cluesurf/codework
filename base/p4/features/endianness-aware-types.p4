#include <core.p4>

// P4 headers serialize every field in explicit big-endian (network) byte order
header NetworkHeader {
    bit<16> port;
}

control EndiannessDemo(out NetworkHeader hdr, out bit<8> byte0, out bit<8> byte1) {
    apply {
        hdr.setValid();
        hdr.port = 16w0x1F90; // 8080
        byte0 = hdr.port[15:8]; // 0x1F
        byte1 = hdr.port[7:0];  // 0x90
    }
}

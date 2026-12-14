#include <core.p4>
#include <ebpf_model.p4>

// Compile to native eBPF machine code via p4c-ebpf + clang:
// p4c-ebpf -o hello.c native-compilation.p4
// clang -O2 -target bpf -c hello.c -o hello.o
header greeting_h {
    bit<88> text; // "Hello, Ada!" (11 ASCII bytes)
}

parser HelloParser(packet_in pkt, out greeting_h hdr) {
    state start {
        pkt.extract(hdr);
        transition accept;
    }
}

control HelloFilter(inout greeting_h hdr, out bool pass) {
    apply {
        hdr.text = 88w0x48656C6C6F2C2041646121; // "Hello, Ada!"
        pass = true;
    }
}

ebpfFilter(HelloParser(), HelloFilter()) main;

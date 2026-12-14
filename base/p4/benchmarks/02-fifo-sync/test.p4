#include <core.p4>
#include <v1model.p4>
#include "code.p4"

struct headers_t {
    fifo_command_t fifo;
}

struct metadata_t {}

parser BenchmarkParser(
    packet_in packet,
    out headers_t headers,
    inout metadata_t meta,
    inout standard_metadata_t standard_metadata
) {
    state start {
        packet.extract(headers.fifo);
        transition accept;
    }
}

control BenchmarkVerifyChecksum(inout headers_t headers, inout metadata_t meta) {
    apply {}
}

control BenchmarkIngress(
    inout headers_t headers,
    inout metadata_t meta,
    inout standard_metadata_t standard_metadata
) {
    FifoSync() fifo_unit;

    apply {
        if (headers.fifo.isValid()) {
            fifo_unit.apply(headers.fifo);
            standard_metadata.egress_spec = 9w1;
        }
    }
}

control BenchmarkEgress(
    inout headers_t headers,
    inout metadata_t meta,
    inout standard_metadata_t standard_metadata
) {
    apply {}
}

control BenchmarkComputeChecksum(inout headers_t headers, inout metadata_t meta) {
    apply {}
}

control BenchmarkDeparser(packet_out packet, in headers_t headers) {
    apply {
        packet.emit(headers.fifo);
    }
}

V1Switch(
    BenchmarkParser(),
    BenchmarkVerifyChecksum(),
    BenchmarkIngress(),
    BenchmarkEgress(),
    BenchmarkComputeChecksum(),
    BenchmarkDeparser()
) main;

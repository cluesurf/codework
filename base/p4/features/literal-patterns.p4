#include <core.p4>

enum HttpLabel {
    Ok,
    NotFound,
    ServerError,
    Other
}

header status_h {
    bit<16> code;
}

parser HttpLabelParser(packet_in pkt, out status_h hdr, out HttpLabel label) {
    state start {
        pkt.extract(hdr);
        transition select(hdr.code) {
            16w200  : on_ok;
            16w404  : on_not_found;
            16w500  : on_server_error;
            default : on_other;
        }
    }
    state on_ok           { label = HttpLabel.Ok;          transition accept; }
    state on_not_found    { label = HttpLabel.NotFound;    transition accept; }
    state on_server_error { label = HttpLabel.ServerError; transition accept; }
    state on_other        { label = HttpLabel.Other;       transition accept; }
}

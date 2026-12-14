#include <core.p4>

extern void connect(in string host, in bit<16> port, in bool tls);

control NamedArgumentsDemo() {
    apply {
        // Bind arguments explicitly by parameter name in reordered form
        connect(
            tls  = true,
            port = 16w443,
            host = "example.com"
        );
    }
}

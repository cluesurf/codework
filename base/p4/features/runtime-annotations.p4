#include <core.p4>

// Annotations are retained in P4Runtime P4Info metadata for control-plane inspection.
@pkginfo(name = "health_service", version = "1.0")
control HealthControl(inout bit<16> status) {
    @route("/health")
    @name("HealthControl.healthCheck")
    action healthCheck() {
        status = 16w200;
    }

    table routes {
        key = { status : exact; }
        actions = { healthCheck; NoAction; }
        default_action = NoAction();
    }

    apply {
        routes.apply();
    }
}

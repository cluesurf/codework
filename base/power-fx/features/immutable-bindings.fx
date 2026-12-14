// Named formulas and With() bindings are immutable constants in Power Fx
port = 8080;
nextPort = port + 1; // 8081

// Attempting Set(port, 9090) or redefining port fails static validation
// because named formulas are strictly read-only declarations
localPort =
    With(
        { boundPort: 8080 },
        boundPort + 1 // 8081; boundPort cannot be reassigned
    );

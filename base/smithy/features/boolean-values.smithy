$version: "2.0"

namespace example.status

structure ReadinessFlags {
    // Distinct Boolean type: numeric 1 is rejected by validation
    isReady: Boolean = true
    hasError: Boolean = false
}

operation CheckReady {
    input := { @required flags: ReadinessFlags }
    output := { @required ok: Boolean }
}

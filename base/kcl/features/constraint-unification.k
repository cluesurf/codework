schema PortConstraint:
    port: int
    check:
        port >= 1024 and port <= 65535, "port must be in 1024..65535"

schema FixedServicePort(PortConstraint):
    port: 8080 = 8080

# Merging a compatible constraint succeeds; a conflicting port fails validation.
resolved = FixedServicePort {
    port = 8080
}

assert resolved.port == 8080
# FixedServicePort { port = 9090 }  # type error: expected literal 8080, got 9090

# Attributes prefixed with `_` are accessible inside the schema and omitted from output.
schema PortConfig:
    _basePort: int = 8000
    httpPort: int = _basePort + 80
    metricsPort: int = _basePort + 90

servicePorts = PortConfig {}
assert servicePorts.httpPort == 8080
assert servicePorts.metricsPort == 8090

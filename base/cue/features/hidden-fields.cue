// Fields prefixed with _ remain visible to sibling expressions while omitted from JSON export.
_basePort:   8000
httpPort:    _basePort + 80 // 8080
metricsPort: _basePort + 90 // 8090

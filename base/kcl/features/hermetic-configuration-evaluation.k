# KCL evaluates purely from static inputs with no ambient clock, file, or network I/O.
schema ServiceConfig:
    host: str
    port: int
    workers: int

serviceConfig = ServiceConfig {
    host = "api.local"
    port = 8080
    workers = 4
}

assert serviceConfig.host == "api.local"
assert serviceConfig.port == 8080
assert serviceConfig.workers == 4

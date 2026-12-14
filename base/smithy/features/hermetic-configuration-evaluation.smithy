$version: "2.0"

namespace example.config

// Pure declarative config evaluated without ambient clock or network reads
metadata serviceConfig = {
    host: "api.local"
    port: 8080
    workers: 4
}

structure ServiceConfig {
    host: String = "api.local"
    port: Integer = 8080
    workers: Integer = 4
}

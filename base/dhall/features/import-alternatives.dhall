-- The ? operator falls back deterministically when the primary import is missing.
let Config = { port : Natural }

let defaultConfig
    : Config
    = { port = 8080 }

let activeConfig
    : Config
    = ./local-config.dhall ? defaultConfig

in  activeConfig

-- Pure configuration modules evaluate identically across machines with
-- zero ambient clock, environment, or network reads.
let ServiceConfig = { host : Text, port : Natural, workers : Natural }

let buildConfig
    : Natural -> ServiceConfig
    = \(baseWorkers : Natural) ->
        { host = "api.local"
        , port = 8080
        , workers = baseWorkers * 2
        }

let serviceConfig = buildConfig 2

let _ =
      assert :
        serviceConfig === { host = "api.local", port = 8080, workers = 4 }

in  serviceConfig

-- Tagged unions model explicit Result values without exceptions.
let PortResult = < Ok : Natural | Err : Text >

let leq
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract b a)

let parsePort
    : Optional Natural -> PortResult
    = \(parsed : Optional Natural) ->
        merge
          { None = PortResult.Err "invalid port"
          , Some =
              \(port : Natural) ->
                if    (Natural/isZero port == False) && leq port 65535
                then  PortResult.Ok port
                else  PortResult.Err "out of range"
          }
          parsed

let _ = assert : parsePort (Some 8080) === PortResult.Ok 8080

let _ = assert : parsePort (Some 0) === PortResult.Err "out of range"

let _ = assert : parsePort (None Natural) === PortResult.Err "invalid port"

in  { PortResult, parsePort }

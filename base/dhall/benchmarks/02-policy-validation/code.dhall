let Environment = < Dev | Prod >

let ContainerUser = < Root | Uid : Natural >

let ImageTag = < Empty | Tag : Text >

let ServiceCandidate =
      { environment : Environment
      , port : Natural
      , replicas : Natural
      , runAsNonRoot : Bool
      , user : ContainerUser
      , imageTag : ImageTag
      }

let PolicyResult = { valid : Bool, violations : List Text }

let leq
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract b a)

let geq
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract a b)

let isValidPort
    : Natural -> Bool
    = \(port : Natural) -> geq port 1 && leq port 65535

let isValidReplicas
    : Environment -> Natural -> Bool
    = \(env : Environment) ->
      \(replicas : Natural) ->
        merge
          { Dev = geq replicas 1
          , Prod = geq replicas 2
          }
          env

let isNonRootUser
    : Bool -> ContainerUser -> Bool
    = \(runAsNonRoot : Bool) ->
      \(user : ContainerUser) ->
        runAsNonRoot
        && merge
             { Root = False
             , Uid = \(uid : Natural) -> geq uid 1
             }
             user

let isNonEmptyTag
    : ImageTag -> Bool
    = \(tag : ImageTag) ->
        merge
          { Empty = False
          , Tag = \(_ : Text) -> True
          }
          tag

let validateService
    : ServiceCandidate -> PolicyResult
    = \(svc : ServiceCandidate) ->
        let portErrors =
              if    isValidPort svc.port
              then  [] : List Text
              else  [ "port_out_of_range" ]

        let replicaErrors =
              if    isValidReplicas svc.environment svc.replicas
              then  [] : List Text
              else  [ "prod_replicas_below_minimum" ]

        let userErrors =
              if    isNonRootUser svc.runAsNonRoot svc.user
              then  [] : List Text
              else  [ "root_user_disallowed" ]

        let tagErrors =
              if    isNonEmptyTag svc.imageTag
              then  [] : List Text
              else  [ "empty_image_tag" ]

        let violations = portErrors # replicaErrors # userErrors # tagErrors

        in  { valid = Natural/isZero (List/length Text violations), violations }

in  { Environment
    , ContainerUser
    , ImageTag
    , ServiceCandidate
    , PolicyResult
    , validateService
    }

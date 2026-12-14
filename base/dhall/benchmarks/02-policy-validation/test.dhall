let policy = ./code.dhall

let validDev
    : policy.ServiceCandidate
    = { environment = policy.Environment.Dev
      , port = 8080
      , replicas = 1
      , runAsNonRoot = True
      , user = policy.ContainerUser.Uid 10001
      , imageTag = policy.ImageTag.Tag "v1.4.2"
      }

let validProd
    : policy.ServiceCandidate
    = validDev // { environment = policy.Environment.Prod, replicas = 3 }

let _ =
      assert :
        policy.validateService validDev
        === { valid = True, violations = [] : List Text }

let _ =
      assert :
        policy.validateService validProd
        === { valid = True, violations = [] : List Text }

let _ =
      assert :
        policy.validateService (validProd // { port = 0 })
        === { valid = False, violations = [ "port_out_of_range" ] }

let _ =
      assert :
        policy.validateService (validProd // { port = 70000 })
        === { valid = False, violations = [ "port_out_of_range" ] }

let _ =
      assert :
        policy.validateService (validProd // { replicas = 1 })
        === { valid = False, violations = [ "prod_replicas_below_minimum" ] }

let _ =
      assert :
        policy.validateService (validProd // { user = policy.ContainerUser.Root })
        === { valid = False, violations = [ "root_user_disallowed" ] }

let _ =
      assert :
        policy.validateService (validProd // { user = policy.ContainerUser.Uid 0 })
        === { valid = False, violations = [ "root_user_disallowed" ] }

let _ =
      assert :
        policy.validateService (validProd // { imageTag = policy.ImageTag.Empty })
        === { valid = False, violations = [ "empty_image_tag" ] }

in  { status = "pass", checkedCases = 8 }

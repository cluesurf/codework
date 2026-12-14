schema ServicePolicy:
    environment: "dev" | "prod"
    port: int
    replicas: int
    runAsNonRoot: bool
    runAsUser: int
    imageTag: str

    check:
        port >= 1 and port <= 65535, "port_out_of_range"
        replicas >= 1 and (environment != "prod" or replicas >= 2), "prod_replicas_below_minimum"
        runAsNonRoot and runAsUser > 0, "root_user_disallowed"
        len(imageTag.strip()) > 0, "empty_image_tag"

validateService = lambda svc: {str:any} -> {str:any} {
    portErr = [] if (svc.port >= 1 and svc.port <= 65535) else ["port_out_of_range"]
    replicaErr = [] if (svc.replicas >= 1 and (svc.environment != "prod" or svc.replicas >= 2)) else ["prod_replicas_below_minimum"]
    userErr = [] if (svc.runAsNonRoot and svc.runAsUser > 0) else ["root_user_disallowed"]
    tagErr = [] if (len(svc.imageTag.strip()) > 0) else ["empty_image_tag"]
    violations = portErr + replicaErr + userErr + tagErr
    {
        valid = len(violations) == 0
        violations = violations
    }
}

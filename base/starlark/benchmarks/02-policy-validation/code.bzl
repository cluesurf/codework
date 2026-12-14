def validate_service(service):
    violations = []

    port = service.get("port", 0)
    if type(port) != "int" or port < 1 or port > 65535:
        violations.append("port_out_of_range")

    environment = service.get("environment", "dev")
    replicas = service.get("replicas", 0)
    if type(replicas) != "int" or replicas < 1 or (environment == "prod" and replicas < 2):
        violations.append("prod_replicas_below_minimum")

    run_as_non_root = service.get("run_as_non_root", False)
    run_as_user = service.get("run_as_user", 0)
    user_ok = False
    if run_as_non_root == True:
        if type(run_as_user) == "int" and run_as_user > 0:
            user_ok = True
        elif type(run_as_user) == "string" and run_as_user.strip() not in ("", "root", "0"):
            user_ok = True
    if not user_ok:
        violations.append("root_user_disallowed")

    image_tag = service.get("image_tag", "")
    if type(image_tag) != "string" or len(image_tag.strip()) == 0:
        violations.append("empty_image_tag")

    return {
        "valid": len(violations) == 0,
        "violations": violations,
    }

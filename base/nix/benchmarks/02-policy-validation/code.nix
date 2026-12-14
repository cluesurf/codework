let
  isValidPort = port: builtins.isInt port && port >= 1 && port <= 65535;

  isValidReplicas =
    environment: replicas:
    builtins.isInt replicas
    && replicas >= 1
    && (environment != "prod" || replicas >= 2);

  isNonRootUser =
    runAsNonRoot: runAsUser:
    runAsNonRoot == true
    && (
      if builtins.isInt runAsUser then
        runAsUser > 0
      else if builtins.isString runAsUser then
        runAsUser != "" && runAsUser != "root" && runAsUser != "0"
      else
        false
    );

  isNonEmptyTag =
    imageTag: builtins.isString imageTag && builtins.stringLength imageTag > 0;

  validateService =
    service:
    let
      portErrors =
        if isValidPort (service.port or null) then
          [ ]
        else
          [ "port_out_of_range" ];
      replicaErrors =
        if isValidReplicas (service.environment or "dev") (service.replicas or 0) then
          [ ]
        else
          [ "prod_replicas_below_minimum" ];
      userErrors =
        if isNonRootUser (service.runAsNonRoot or false) (service.runAsUser or 0) then
          [ ]
        else
          [ "root_user_disallowed" ];
      tagErrors =
        if isNonEmptyTag (service.imageTag or "") then
          [ ]
        else
          [ "empty_image_tag" ];
      violations = portErrors ++ replicaErrors ++ userErrors ++ tagErrors;
    in
    {
      valid = violations == [ ];
      inherit violations;
    };
in
{
  inherit
    isValidPort
    isValidReplicas
    isNonRootUser
    isNonEmptyTag
    validateService
    ;
}

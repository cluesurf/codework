local isInt(v) = std.isNumber(v) && std.floor(v) == v;

local isValidPort(port) =
  isInt(port) && port >= 1 && port <= 65535;

local isValidReplicas(environment, replicas) =
  isInt(replicas) && replicas >= 1 && (environment != 'prod' || replicas >= 2);

local isNonRootUser(runAsNonRoot, runAsUser) =
  runAsNonRoot == true && (
    if isInt(runAsUser) then runAsUser > 0
    else if std.isString(runAsUser) then runAsUser != '' && runAsUser != 'root' && runAsUser != '0'
    else false
  );

local isNonEmptyTag(tag) =
  std.isString(tag) && std.length(std.stripChars(tag, ' \t\n\r')) > 0;

local validateService(service) =
  local violations =
    (if isValidPort(std.get(service, 'port', 0)) then [] else ['port_out_of_range'])
    + (if isValidReplicas(std.get(service, 'environment', 'dev'), std.get(service, 'replicas', 0)) then [] else ['prod_replicas_below_minimum'])
    + (if isNonRootUser(std.get(service, 'runAsNonRoot', false), std.get(service, 'runAsUser', 0)) then [] else ['root_user_disallowed'])
    + (if isNonEmptyTag(std.get(service, 'imageTag', '')) then [] else ['empty_image_tag']);
  {
    valid: std.length(violations) == 0,
    violations: violations,
  };

{
  validateService: validateService,
}

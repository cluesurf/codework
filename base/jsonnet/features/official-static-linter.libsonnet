// Check with the official linter: jsonnet-lint official-static-linter.libsonnet
// Flags unused locals (e.g. `local temp = 5;`) and redundant `flag == true`.
local evaluateFlag(flag) =
  if flag then 'enabled' else 'disabled';

{
  evaluateFlag:: evaluateFlag,
  active: evaluateFlag(true),
  inactive: evaluateFlag(false),
}

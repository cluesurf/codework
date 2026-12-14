LET $semver = /^\d+\.\d+\.\d+$/;

RETURN {
  valid: string::matches("1.4.2", $semver),
  invalid: string::matches("v1.4", $semver),
};

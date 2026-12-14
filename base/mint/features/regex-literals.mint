module Versions {
  fun checkSemver : Tuple(Bool, Bool) {
    let semver = /^\d+\.\d+\.\d+$/
    let valid = Regexp.match("1.4.2", semver)
    let invalid = Regexp.match("v1.4", semver)
    {valid, invalid}
  }
}

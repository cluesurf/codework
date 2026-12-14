const semverPattern = /^\d+\.\d+\.\d+$/

function matches(version) {
  return semverPattern.test(version)
}

console.log(matches('1.4.2'))
console.log(matches('v1.4'))

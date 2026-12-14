const semver = /^\d+\.\d+\.\d+$/

console.log(semver.test("1.4.2")) # true
console.log(semver.test("v1.4"))  # false

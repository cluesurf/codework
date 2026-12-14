let semverPattern = %re("/^\d+\.\d+\.\d+$/")

let matches = (version: string): bool => semverPattern->RegExp.test(version)

assert(matches("1.4.2") == true)
assert(matches("v1.4") == false)
Console.log((matches("1.4.2"), matches("v1.4")))

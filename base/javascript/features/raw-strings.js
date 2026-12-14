const rawPath = String.raw`C:\users\ada\notes.txt`
const segments = rawPath.split('\\')

console.log(rawPath)
console.log(segments.length)
console.log(segments[segments.length - 1])

// Embeds version.txt at compile time via loadTextContent without runtime filesystem access
var embeddedVersion = trim(loadTextContent('./version.txt'))

output version string = embeddedVersion

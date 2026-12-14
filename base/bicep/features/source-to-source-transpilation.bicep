// Transpiles to ARM JSON via: bicep build greet.bicep
func greet(name string) string => 'Hello, ${name}!'

output greeting string = greet('Ada')

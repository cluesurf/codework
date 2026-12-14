// Canonical style produced by: bicep format main.bicep
func greet(name string) string => 'Hello, ${name}!'

output greeting string = greet('Ada')

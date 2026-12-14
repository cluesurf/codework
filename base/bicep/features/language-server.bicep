// Official Bicep Language Server provides hover types and go-to-definition for greet
@description('Formats a greeting message')
func greet(name string) string => 'Hello, ${name}!'

output message string = greet('Ada')

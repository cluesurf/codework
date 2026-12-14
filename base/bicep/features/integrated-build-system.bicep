// Built with native toolchain: bicep build main.bicep --outfile greet-cli.json
param name string = 'Ada'

func greet(target string) string => 'Hello, ${target}!'

output greeting string = greet(name)

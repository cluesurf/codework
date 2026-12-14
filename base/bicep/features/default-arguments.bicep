param recipient string = 'Ada'
param defaultPunctuation string = '!'

func greet(name string, punctuation string) string => 'Hello, ${name}${punctuation}'

output defaultGreeting string = greet(recipient, defaultPunctuation)
output customGreeting string = greet(recipient, '?')

module DefaultArguments

greet : String -> {default "!" punctuation : String} -> String
greet name = "Hello, " ++ name ++ punctuation

excitedGreeting : String
excitedGreeting = greet "Ada"

questionGreeting : String
questionGreeting = greet "Ada" {punctuation = "?"}

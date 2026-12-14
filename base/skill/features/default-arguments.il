; @optional parameter with default punctuation value
procedure(greet(name @optional (punctuation "!"))
  strcat("Hello, " name punctuation)
)

printf("%s\n" greet("Ada"))
printf("%s\n" greet("Ada" "?"))

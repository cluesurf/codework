# Double-quoted strings interpret escape sequences such as \" and \n.
greeting := "Hello, \"world\"\n":

printf("%s", greeting);
print(length(greeting)); # 15

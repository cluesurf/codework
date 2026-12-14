% Double-quoted string literals interpret standard escape sequences
variable greeting = "Hello, \"world\"\n";
variable count = strlen(greeting);

vmessage("length = %d", count);
fputs(greeting, stdout);

const greeting = "Hello, \"world\"\n";

assert(greeting.size == 15);
assert(greeting.endsWith("\n"));
write(greeting);
writeln("length=", greeting.size);

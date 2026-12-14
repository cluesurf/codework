% Double-quoted strings escape '"' as '""'; compose interprets '\n'
greeting = compose("Hello, ""world""\n");
expectedLen = strlength(greeting);

assert(expectedLen == 15);
assert(startsWith(greeting, "Hello, ""world"""));
assert(endsWith(greeting, newline));

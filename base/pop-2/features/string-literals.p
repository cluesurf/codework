comment Single-quoted string literal with escaped quotes and newline;
vars greeting;
'Hello, "world"\n' -> greeting;
datalength(greeting) =>
subscr(1, greeting) =>

divert(`-1')dnl
define(`greeting', `Hello, "world"
')dnl
divert(`0')dnl
greeting`'dnl
length=len(greeting)

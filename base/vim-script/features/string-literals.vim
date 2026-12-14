vim9script

var greeting = "Hello, \"world\"\n"
echo greeting[-1 : ] == "\n"
echo strchars(greeting)

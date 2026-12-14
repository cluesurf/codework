# Backticks capture stdout from an external command into the expression
word = "`echo hello`"
greeting = "Say: " . word
print greeting

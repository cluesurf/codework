greeting = "Hello, \"world\"\n"

check:
  string-length(greeting) is 15
  string-char-at(greeting, 14) is "\n"
end

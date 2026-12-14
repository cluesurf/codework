\version "2.24.0"

greeting = "Hello, \"world\"\n"

#(ly:message "length=~a ends-newline=~a"
  (string-length greeting)
  (char=? (string-ref greeting (- (string-length greeting) 1)) #\newline))

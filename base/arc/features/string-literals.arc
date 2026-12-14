(let greeting "Hello, \"world\"\n"
  (prn (len greeting))
  (prn (is (greeting (- (len greeting) 1)) #\newline))
  (pr greeting))

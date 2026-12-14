(local greeting "Hello, \"world\"\n")

(print (length greeting))
(print (= (string.byte greeting (length greeting)) 10))

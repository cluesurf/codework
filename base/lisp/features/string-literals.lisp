(let ((greeting "Hello, \"world\"
"))
  (list (search "\"world\"" greeting)
        (char= (char greeting (1- (length greeting))) #\Newline)))

;;; -*- lexical-binding: t; -*-

(let ((greeting "Hello, \"world\"\n"))
  (princ greeting)
  (princ (format "length=%d newline-end=%S\n"
                 (length greeting)
                 (= (aref greeting (1- (length greeting))) ?\n))))

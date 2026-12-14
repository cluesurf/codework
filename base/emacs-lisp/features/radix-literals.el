;;; -*- lexical-binding: t; -*-

(let ((binary #b101010)
      (octal #o52)
      (hexadecimal #x2A))
  (princ (format "binary=%d octal=%d hexadecimal=%d\n" binary octal hexadecimal))
  (princ (format "all-equal=%S\n" (= binary octal hexadecimal))))

;;; -*- lexical-binding: t; -*-

(let ((letter ?A)
      (omega ?Ω))
  (princ (format "letter=%d characterp=%S\n" letter (characterp letter)))
  (princ (format "omega=%d characterp=%S\n" omega (characterp omega))))

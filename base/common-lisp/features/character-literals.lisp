;; Character objects use #\ syntax, distinct from 1-element strings.
(let ((letter #\A)
      (omega #\Ω))
  (format t "letter: char=~A string=~A code=~A~%"
          (characterp letter) (stringp letter) (char-code letter))
  (format t "omega:  char=~A string=~A code=~A~%"
          (characterp omega) (stringp omega) (char-code omega)))

; ISLISP interactive REPL session (e.g. Easy-ISLisp / OpenLisp):
; > (defglobal x 21)
; X
; > (* x 2)
; 42
(defglobal x 21)
(format (standard-output) "~D~%" (* x 2))

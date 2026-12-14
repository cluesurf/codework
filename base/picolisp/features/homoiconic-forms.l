# Manipulate code as an ordinary list and evaluate the result
(let Form '(+ 2 3)
   (prinl (car Form))
   (let Rewritten (cons '* (cdr Form))
      (prinl Rewritten " -> " (eval Rewritten)) ) )
(bye)

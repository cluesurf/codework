# Parse and evaluate a source expression dynamically at runtime
(let Source "(* 6 7)"
   (prinl (eval (car (str Source)))) )
(bye)

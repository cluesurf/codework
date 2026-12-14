# Quote suppresses evaluation and preserves the list structure
(let Form '(+ 1 2)
   (prinl (length Form) " " (car Form) " " Form) )
(bye)

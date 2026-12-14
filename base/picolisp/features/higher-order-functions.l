# Pass an anonymous function into applyTwice
(de applyTwice (Fn Value)
   (Fn (Fn Value)) )

(prinl (applyTwice '((X) (+ X 3)) 4))
(bye)

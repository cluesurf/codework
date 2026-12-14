# curry builds an anonymous function capturing Step
(de makeAdder (Step)
   (curry (Step) (X)
      (+ X Step) ) )

(let AddFive (makeAdder 5)
   (prinl (AddFive 7)) )
(bye)

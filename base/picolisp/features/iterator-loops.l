# Iterate over list elements directly with for
(let (Words '("ant" "bear" "cat") Total 0)
   (for W Words
      (inc 'Total (length W)) )
   (prinl Total) )
(bye)

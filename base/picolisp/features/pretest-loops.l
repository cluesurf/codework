# while tests condition before entering the body
(de halvings (N)
   (let Count 0
      (while (> N 1)
         (setq N (/ N 2))
         (inc 'Count) )
      Count ) )

(prinl (halvings 1) " " (halvings 16))
(bye)

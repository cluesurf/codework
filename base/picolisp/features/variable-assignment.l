# Mutate a local binding through setq and return the final value
(de finalScore ()
   (let Score 10
      (setq Score (+ Score 15))
      (setq Score 40)
      Score ) )

(prinl (finalScore))
(bye)

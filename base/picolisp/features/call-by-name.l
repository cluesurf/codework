# Atomic parameter receives unevaluated argument list (FEXPR)
(setq Tick 0)
(de nextTick () (inc 'Tick))

(de repeatTwice Args
   (+ (eval (car Args)) (eval (car Args))) )

(prinl (repeatTwice (nextTick)))
(bye)

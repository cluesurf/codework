# Built-in and/or skip right operands when left decides outcome
(setq ProbeCount 0)
(de probeSideEffect () (inc 'ProbeCount) T)

(de safeDivides (Divisor Dividend)
   (and (n0 Divisor) (=0 (% Dividend Divisor))) )

(prinl (safeDivides 0 10))
(prinl (or T (probeSideEffect)))
(prinl ProbeCount)
(bye)

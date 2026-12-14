; Anonymous lexical closure capturing step in SKILL++
inScheme(
  (define (makeAdder step)
    (lambda (x) (plus x step)))
  (define addFive (makeAdder 5))
  (printf "%d\n" (addFive 7))
)

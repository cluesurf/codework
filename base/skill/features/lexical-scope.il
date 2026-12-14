; SKILL++ inScheme enforces lexical scope over caller bindings
inScheme(
  let(((base 10))
    (define (addBase x) (plus x base))
    (define (caller)
      (let ((base 100))
        (addBase 5)))
    (printf "%d\n" (caller))
  )
)

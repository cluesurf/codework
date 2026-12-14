\version "2.24.0"

clamp = #(define-scheme-function (value low high) (number? number? number?)
  (cond
    ((< value low) low)
    ((> value high) high)
    (else value)))

\markup {
  \column {
    \line { "clamp(15, 0, 10) =" #(number->string (clamp 15 0 10)) }
    \line { "clamp(-2, 0, 10) =" #(number->string (clamp -2 0 10)) }
  }
}

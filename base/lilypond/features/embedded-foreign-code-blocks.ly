\version "2.24.0"

% Embedded Guile Scheme block reads host numbers a and b and returns a + b
addFast = #(define-scheme-function (a b) (number? number?)
  (+ a b))

\markup {
  \line { "Sum:" #(number->string (addFast 19 23)) }
}

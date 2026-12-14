\version "2.24.0"

% Double an integer input using LilyPond's embedded Scheme layer
doubleValue = #(define-scheme-function (n) (number?)
  (* 2 n)) % return 2 * n

\markup #(number->string (doubleValue 21)) % prints 42

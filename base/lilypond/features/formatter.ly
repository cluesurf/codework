\version "2.24.0"

% Canonically formatted with: ly reformat greet.ly
greet = #(define-scheme-function (name) (string?)
  (string-append "Hello, " name "!"))

\markup {
  \line { #(greet "Ada") }
}

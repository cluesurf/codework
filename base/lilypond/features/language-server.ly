\version "2.24.0"

greet = #(define-scheme-function (name) (string?)
  (string-append "Hello, " name "!"))

\markup {
  \line { #(greet "Ada") }
}

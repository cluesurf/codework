\version "2.24.0"

#(define items '("Ada" "Lin"))

\markup {
  \column {
    \bold "Members"
    #(make-column-markup
      (map (lambda (name) (string-append "- " name)) items))
  }
}

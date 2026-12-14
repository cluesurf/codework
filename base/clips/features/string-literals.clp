; Backslash escapes quotes inside string literals; format %n appends a line feed.
(deffunction check-greeting ()
  (bind ?quoted "Hello, \"world\"")
  (bind ?greeting (format nil "%s%n" ?quoted))
  (printout t ?greeting)
  (printout t (str-length ?greeting) crlf))

(check-greeting)

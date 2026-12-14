; Rule patterns match constant literals directly and negate them for a fallback arm.
(defrule http-ok
  (http-code 200)
  =>
  (printout t "200 -> ok" crlf))

(defrule http-not-found
  (http-code 404)
  =>
  (printout t "404 -> not_found" crlf))

(defrule http-error
  (http-code 500)
  =>
  (printout t "500 -> server_error" crlf))

(defrule http-other
  (http-code ?c&~200&~404&~500)
  =>
  (printout t ?c " -> other" crlf))

(deffacts sample-requests
  (http-code 200) (http-code 404) (http-code 418))

(reset)
(run)

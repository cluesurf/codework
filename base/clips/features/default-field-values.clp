; Omitted deftemplate slots automatically receive their declared default values.
(deftemplate server-options
  (slot host (type STRING) (default "localhost"))
  (slot port (type INTEGER) (default 8080))
  (slot tls (type SYMBOL) (allowed-symbols FALSE TRUE) (default FALSE)))

(deffunction show-options ()
  (bind ?opts (assert (server-options (port 9000))))
  (printout t
    "host=" (fact-slot-value ?opts host)
    " port=" (fact-slot-value ?opts port)
    " tls=" (fact-slot-value ?opts tls) crlf))

(show-options)

; deftemplate defines structured records with named slots.
(deftemplate book
  (slot title (type STRING))
  (slot pages (type INTEGER)))

(deffunction format-book (?record)
  (format nil "%s (%d pages)"
    (fact-slot-value ?record title)
    (fact-slot-value ?record pages)))

(bind ?sicp (assert (book (title "SICP") (pages 657))))
(printout t (format-book ?sicp) crlf)

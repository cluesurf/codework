; return exits a deffunction immediately without scanning remaining elements.
(deffunction first-even ($?nums)
  (progn$ (?n ?nums)
    (if (= (mod ?n 2) 0)
      then (return ?n)))
  -1)

(printout t (first-even 1 3 8 10) crlf)
(printout t (first-even 1 3 5) crlf)

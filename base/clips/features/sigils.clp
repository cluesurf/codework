; Leading sigils mark variable categories: ? scalar, $? multifield, ?* * global.
(defglobal ?*meta-active* = 1)

(deffunction summarize-sigils (?count $?scores)
  (if (= ?*meta-active* 1)
    then (+ ?count (length$ ?scores))
    else 0))

(printout t (summarize-sigils 2 10 20) crlf)

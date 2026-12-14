(defn http-label [code]
  (match code
    200 "ok"
    404 "not_found"
    500 "server_error"
    _ "other"))

(print (http-label 200)) ; => ok
(print (http-label 404)) ; => not_found
(print (http-label 418)) ; => other

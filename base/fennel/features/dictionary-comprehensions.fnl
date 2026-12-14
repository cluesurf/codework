(fn odd-squares [numbers]
  (collect [_ number (ipairs numbers)]
    (when (= (% number 2) 1)
      (values number (* number number)))))

(local squares (odd-squares [1 2 3 4 5]))
(print (. squares 1) (. squares 3) (. squares 5))

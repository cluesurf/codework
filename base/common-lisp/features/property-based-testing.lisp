;; Uses FiveAM property-based testing (for-all) over 100 generated trials.
(asdf:load-system :fiveam)

(fiveam:def-suite list-properties)
(fiveam:in-suite list-properties)

(fiveam:test reverse-involutive
  (let ((fiveam:*num-trials* 100))
    (fiveam:for-all ((xs (fiveam:gen-list :elements (fiveam:gen-integer))))
      (fiveam:is (equal (reverse (reverse xs)) xs)))))

(fiveam:run! 'list-properties)

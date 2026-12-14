(defun circle-area (radius)
  (* 3.141592653589793 radius radius))

(defun safe-div (a b)
  (block done
    (with-handler (lambda (c)
                    (return-from done (if (= a 0.0) 'nan 'infinity)))
      (/ a b))))

(format (standard-output) "area=~G 1/0=~A 0/0=~A~%"
        (circle-area 2.5) (safe-div 1.0 0.0) (safe-div 0.0 0.0))

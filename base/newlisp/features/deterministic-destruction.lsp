(set 'log '())

(define (with-guard name body)
  (let (result nil)
    (catch (body) 'result)
    (push (string "drop:" name) log -1)
    result))

(with-guard "outer"
  (fn ()
    (with-guard "inner"
      (fn () "work"))))

(println log)

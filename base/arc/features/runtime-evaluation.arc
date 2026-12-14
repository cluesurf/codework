(let source "(* 6 7)"
  (let expr (read (instring source))
    (prn (eval expr))))

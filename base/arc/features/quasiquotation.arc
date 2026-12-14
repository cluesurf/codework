(let scale 3
  (let form `(* ,scale x)
    (prn form)
    (prn (eval `(let x 5 ,form)))))

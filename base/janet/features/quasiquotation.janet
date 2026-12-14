(def scale 3)
(def form ~(* ,scale x))

(print (deep= form '(* 3 x))) # true

(def sandbox (make-env root-env))
(put sandbox 'x @{:value 5})
(def compiled (compile form sandbox))

(print (compiled)) # 15

(mac make-getters (prefix fields)
  `(do ,@(map (fn (field)
                `(def ,(sym (string prefix "-get-" field)) (record)
                   (record ',field)))
              fields)))

(make-getters point (x y))

(let p (obj x 3 y 8)
  (prn (point-get-x p))
  (prn (point-get-y p)))

(defmacro make-getters [type-name fields]
  (def definitions @[])
  (each field fields
    (def getter-name (symbol type-name "-get-" field))
    (def field-key (keyword field))
    (array/push definitions
      ~(defn ,getter-name [record]
         (record ,field-key))))
  ~(upscope ,;definitions))

(make-getters point [x y])

(def origin {:x 3 :y 8})
(print (point-get-x origin)) # 3
(print (point-get-y origin)) # 8

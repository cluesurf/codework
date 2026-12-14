(def sum-actions
  {:number scan-number
   :top (fn [left right] (+ left right))})

(def sum-grammar
  (peg/compile
    ~{:number (/ (<- (some :d)) ,(sum-actions :number))
      :space (any :s)
      :main (/ (* :space :number :space "+" :space :number :space -1)
               ,(sum-actions :top))}))

(defn parse-sum [text]
  (first (peg/match sum-grammar text)))

(print (parse-sum "14 + 28")) # 42
(print (parse-sum "3 + 4"))   # 7

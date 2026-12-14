(import '[java.nio.charset StandardCharsets])

(defn next-token [^bytes data ^ints pos-arr]
  (let [len (alength data)]
    (loop [i (aget pos-arr 0)]
      (if (and (< i len)
               (let [c (bit-and (int (aget data i)) 0xFF)]
                 (or (= c 32) (= c 9) (= c 10) (= c 13))))
        (recur (inc i))
        (if (>= i len)
          (do
            (aset pos-arr 0 i)
            nil)
          (let [start i]
            (loop [j i]
              (if (and (< j len)
                       (let [c (bit-and (int (aget data j)) 0xFF)]
                         (and (not= c 32) (not= c 9) (not= c 10) (not= c 13))))
                (recur (inc j))
                (do
                  (aset pos-arr 0 j)
                  (String. data (int start) (int (- j start)) StandardCharsets/US_ASCII))))))))))

(defn mat-mul [n ^doubles a ^doubles b ^doubles c]
  (dotimes [i n]
    (let [i-row (* i n)]
      (dotimes [k n]
        (let [aik (aget a (+ i-row k))
              k-row (* k n)]
          (dotimes [j n]
            (let [idx (+ i-row j)]
              (aset c idx (+ (aget c idx) (* aik (aget b (+ k-row j))))))))))))

(defn multiply-matrices [^long n ^doubles a ^doubles b]
  (let [cnt (* n n)
        ^doubles c (double-array cnt)]
    (mat-mul n a b c)
    (let [trace (loop [i 0 acc 0.0]
                  (if (< i n)
                    (recur (inc i) (+ acc (aget c (+ (* i n) i))))
                    acc))
          total-sum (loop [i 0 acc 0.0]
                      (if (< i cnt)
                        (recur (inc i) (+ acc (aget c i)))
                        acc))
          mid (quot n 2)]
      {:size n
       :trace trace
       :sum total-sum
       :corners [(aget c 0) (aget c (+ (* mid n) mid)) (aget c (dec cnt))]})))

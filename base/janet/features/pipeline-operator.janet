(defn capitalize-word [word]
  (string (string/ascii-upper (string/slice word 0 1))
          (string/ascii-lower (string/slice word 1))))

(defn join-words [words]
  (string/join words " "))

(defn normalize-name [raw-text]
  (->> raw-text
       string/trim
       (string/split " ")
       (filter |(not (empty? $)))
       (map capitalize-word)
       join-words))

(print (normalize-name " ada lovelace ")) # Ada Lovelace

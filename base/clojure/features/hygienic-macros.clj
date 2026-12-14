(defmacro swap-atoms! [first-atom second-atom]
  `(let [temp# (deref ~first-atom)]
     (reset! ~first-atom (deref ~second-atom))
     (reset! ~second-atom temp#)))

(let [temp (atom "first")
      other (atom "second")]
  (swap-atoms! temp other)
  (println [@temp @other])) ; => [second first]

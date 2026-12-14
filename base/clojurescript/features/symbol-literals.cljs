(let [left 'ready
      right 'ready
      other 'paused]
  (assert (= left right))
  (assert (not= left other))
  (js/console.log (pr-str [left other])))

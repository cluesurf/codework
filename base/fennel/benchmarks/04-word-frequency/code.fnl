(fn count-words [text top-count]
  (local counts {})
  (var total-words 0)
  (each [word (string.gmatch text "[A-Za-z]+")]
    (local lower (string.lower word))
    (tset counts lower (+ (or (. counts lower) 0) 1))
    (set total-words (+ total-words 1)))

  (local entries [])
  (each [word count (pairs counts)]
    (table.insert entries {: word : count}))

  (table.sort entries
    (fn [left right]
      (if (~= left.count right.count)
          (> left.count right.count)
          (< left.word right.word))))

  (local unique-words (length entries))
  (local limit (math.min top-count unique-words))
  (local top-entries [])
  (for [index 1 limit]
    (table.insert top-entries (. entries index)))
  (values top-entries total-words unique-words))

{: count-words}

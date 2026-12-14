# In Janet slices, negative indices count backward from the end boundary:
# -1 is past the last element, -2 is the final element, and -3 is second-to-last.
(defn tail-pair [items]
  (def final-item (first (slice items -2 -1)))
  (def previous-item (first (slice items -3 -2)))
  [final-item previous-item])

(pp (tail-pair [10 20 30 40 50])) # (50 40)

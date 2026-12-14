(defn format-status [name unread-count]
  f"Hello, {name} ({unread-count} unread)")

(setv message (format-status "Ada" 3))
(assert (= message "Hello, Ada (3 unread)"))
(print message) ; => Hello, Ada (3 unread)

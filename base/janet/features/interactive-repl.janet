# Interactive session via `janet`:
#   janet:1:> (def x 21)
#   21
#   janet:2:> (* x 2)
#   42
(def prompts @["(def x 21)\n" "(* x 2)\n"])
(var cursor 0)

(defn next-chunk [buffer _parser]
  (when (< cursor (length prompts))
    (buffer/push-string buffer (prompts cursor))
    (++ cursor)
    buffer))

(repl next-chunk)

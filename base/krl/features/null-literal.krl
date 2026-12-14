; NIL serves as the dedicated absent value, distinct from "" and 0
(SETQ nickname NIL)

(DEFINEQ
  (displayName (name)
    (COND
      ((NULL name) "guest")
      (T name))))

(LIST (displayName nickname)
      (NULL "")
      (NULL 0)) ; => ("guest" NIL NIL)

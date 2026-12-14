; Dynamic binding resolves scale from the active caller frame
(SETQ scale 2)

(DEFINEQ
  (scaled (value)
    (ITIMES value scale)))

(DEFINEQ
  (withScaleTen (value)
    (PROG ((scale 10))
      (RETURN (scaled value)))))

(LIST (withScaleTen 4) (scaled 4)) ; => (40 8)

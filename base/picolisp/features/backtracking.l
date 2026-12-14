# Built-in Pilog engine backtracks across failed choice points
(be color (red))
(be color (green))
(be color (blue))
(be allowed (blue))

(prinl (solve '((color @C) (allowed @C)) @C))
(bye)

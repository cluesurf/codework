(macro inspect-quoted []
  (local form `(+ 1 2))
  `(values ,(length form) ,(tostring (. form 1))))

(local (element-count operator-name) (inspect-quoted))
(print element-count operator-name)

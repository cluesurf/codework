(in-package "ACL2")

(defconst *from-binary* #b101010)
(defconst *from-octal* #o52)
(defconst *from-hex* #x2A)

(defthm radix-literals-equal-42
  (and (equal *from-binary* 42)
       (equal *from-octal* 42)
       (equal *from-hex* 42)
       (= *from-binary* *from-octal* *from-hex*)))

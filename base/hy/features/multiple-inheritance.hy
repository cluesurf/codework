(defclass Printable []
  (defn print-label [self]
    "label"))

(defclass Serializable []
  (defn to-bytes [self]
    [1 2]))

(defclass Document [Printable Serializable]
  "Inherits behavior from both Printable and Serializable.")

(setv document (Document))
(print (.print-label document)) ; => label
(print (.to-bytes document))    ; => [1, 2]

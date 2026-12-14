# Derive +Document from both +Printable and +Serializable
(class +Printable)
(dm printLabel> () "label")

(class +Serializable)
(dm toBytes> () (list 1 2))

(class +Document +Printable +Serializable)

(let Doc (new '(+Document))
   (prinl (printLabel> Doc) " " (toBytes> Doc)) )
(bye)

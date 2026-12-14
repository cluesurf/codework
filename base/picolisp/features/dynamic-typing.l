# Runtime value tags allow rebinding Slot across types
(let Slot 10
   (prinl (+ Slot 5))
   (setq Slot "ten")
   (prinl (length Slot)) )
(bye)

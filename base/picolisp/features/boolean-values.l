# Truth values T and NIL with logical NOT, AND, and OR
(let (IsReady T HasError NIL)
   (prinl (and IsReady (not HasError)))
   (prinl (or (not IsReady) HasError))
   (prinl (bool 1)) )
(bye)

# Unbound logic variable solved relationally through Pilog append
(be myAppend (NIL @Ys @Ys))
(be myAppend ((@H . @T) @Ys (@H . @Zs))
   (myAppend @T @Ys @Zs) )

(prinl (solve '((myAppend (1 2) @Target (1 2 3 4))) @Target))
(bye)

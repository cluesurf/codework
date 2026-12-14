(in-package "ACL2")

(defconst *mask-a* #b1100)
(defconst *mask-b* #b1010)

(defthm bitwise-results
  (and (equal (logand *mask-a* *mask-b*) #b1000)
       (equal (logior *mask-a* *mask-b*) #b1110)
       (equal (logxor *mask-a* *mask-b*) #b0110)
       (equal (logand (lognot *mask-a*) #b1111) #b0011)))

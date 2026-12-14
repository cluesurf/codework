(in-package "ACL2")
(include-book "centaur/gl/gl" :dir :system)

;; Model a 4-node directed graph (nodes 0..3) as a 16-bit adjacency bitmask.
;; Bit (4*i + j) is 1 iff edge i -> j exists.
(defun step-neighbors (adj mask)
  (logior (if (logbitp 0 mask) (logand (ash adj 0) #xF) 0)
          (if (logbitp 1 mask) (logand (ash adj -4) #xF) 0)
          (if (logbitp 2 mask) (logand (ash adj -8) #xF) 0)
          (if (logbitp 3 mask) (logand (ash adj -12) #xF) 0)))

;; Positive-length reachability (^next) up to `steps` hops.
(defun reach-plus (adj start steps)
  (declare (xargs :measure (nfix steps)))
  (if (or (zp steps) (equal steps 1))
      (step-neighbors adj (ash 1 start))
      (let ((prev (reach-plus adj start (- steps 1))))
        (logior prev (step-neighbors adj prev)))))

(defun strictly-dag-p (adj)
  (equal (logand adj #xF731) 0))

;; GL bit-blasts all 2^16 4-node graphs via SAT; omitting (strictly-dag-p adj)
;; yields a concrete cyclic counterexample violating acyclicity.
(gl::def-gl-thm bounded-4-node-acyclic
  :hyp (and (unsigned-byte-p 16 adj)
            (strictly-dag-p adj))
  :concl (not (logbitp 0 (reach-plus adj 0 4)))
  :g-bindings `((adj ,(gl::g-int 0 1 17))))

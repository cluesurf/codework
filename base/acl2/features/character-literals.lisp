(in-package "ACL2")

;; ACL2 character literals (#\A) have a distinct characterp type backed by
;; 8-bit char-code values (0..255); higher Unicode scalars like Greek Omega
;; (U+03A9 = 937) are represented as UTF-8 bytes or scalar integers.
(defconst *letter* #\A)
(defconst *omega-utf8* '(#xCE #xA9))

(defun utf8-two-byte-code-point (bytes)
  (declare (xargs :guard (and (true-listp bytes)
                              (= (len bytes) 2)
                              (natp (first bytes))
                              (natp (second bytes)))))
  (logior (ash (logand (first bytes) #x1F) 6)
          (logand (second bytes) #x3F)))

(defthm character-code-points
  (and (characterp *letter*)
       (not (stringp *letter*))
       (equal (char-code *letter*) 65)
       (equal (utf8-two-byte-code-point *omega-utf8*) 937)))

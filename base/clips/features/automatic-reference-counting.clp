; CLIPS reference-counts runtime objects and runs delete handlers deterministically.
(defglobal ?*log* = (create$))

(defclass TRACKED-BUFFER (is-a USER)
  (role concrete)
  (slot label (type STRING) (create-accessor read-write))
  (slot refs (type INTEGER) (default 1) (create-accessor read-write)))

(defmessage-handler TRACKED-BUFFER delete before ()
  (bind ?*log* (create$ ?*log* (str-cat "deinit:" ?self:label))))

(deffunction retain-buffer (?buf)
  (send ?buf put-refs (+ (send ?buf get-refs) 1))
  ?buf)

(deffunction release-buffer (?buf)
  (bind ?remaining (- (send ?buf get-refs) 1))
  (send ?buf put-refs ?remaining)
  (if (= ?remaining 0) then (unmake-instance ?buf)))

(bind ?first (make-instance of TRACKED-BUFFER (label "alpha")))
(bind ?second (retain-buffer ?first))
(release-buffer ?first)
(printout t "after first: " ?*log* crlf)
(release-buffer ?second)
(printout t "after second: " ?*log* crlf)

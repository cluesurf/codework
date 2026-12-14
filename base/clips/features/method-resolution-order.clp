; COOL linearizes diamond inheritance so call-next-handler visits each ancestor once.
(defclass BASE (is-a USER) (role concrete))
(defclass LEFT (is-a BASE) (role concrete))
(defclass RIGHT (is-a BASE) (role concrete))
(defclass CHILD (is-a LEFT RIGHT) (role concrete))

(defmessage-handler BASE trace primary () (create$ "Base"))
(defmessage-handler RIGHT trace primary () (create$ "Right" (call-next-handler)))
(defmessage-handler LEFT trace primary () (create$ "Left" (call-next-handler)))
(defmessage-handler CHILD trace primary () (create$ "Child" (call-next-handler)))

(printout t (class-superclasses CHILD inherit) crlf)
(printout t (send (make-instance of CHILD) trace) crlf)

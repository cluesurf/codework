; COOL composes before (specific-first), primary, and after (general-first) handlers.
(defglobal ?*trace* = (create$))

(defclass BASE-RECORD (is-a USER) (role concrete))
(defclass CHECKED-RECORD (is-a BASE-RECORD) (role concrete))

(defmessage-handler BASE-RECORD validate before ()
  (bind ?*trace* (create$ ?*trace* "before:base")))
(defmessage-handler CHECKED-RECORD validate before ()
  (bind ?*trace* (create$ ?*trace* "before:checked")))
(defmessage-handler CHECKED-RECORD validate primary ()
  (bind ?*trace* (create$ ?*trace* "primary:checked")))
(defmessage-handler BASE-RECORD validate after ()
  (bind ?*trace* (create$ ?*trace* "after:base")))
(defmessage-handler CHECKED-RECORD validate after ()
  (bind ?*trace* (create$ ?*trace* "after:checked")))

(bind ?rec (make-instance of CHECKED-RECORD))
(send ?rec validate)
(printout t ?*trace* crlf)

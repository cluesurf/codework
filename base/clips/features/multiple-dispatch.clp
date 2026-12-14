; Generic functions dispatch on the runtime classes of all arguments.
(defclass ASTEROID (is-a USER) (role concrete))
(defclass SHIP (is-a USER) (role concrete))

(defgeneric collide)
(defmethod collide ((?a SHIP) (?b ASTEROID)) "shield hit")
(defmethod collide ((?a ASTEROID) (?b SHIP)) "shield hit")
(defmethod collide ((?a ASTEROID) (?b ASTEROID)) "bounce")
(defmethod collide ((?a SHIP) (?b SHIP)) "docking alert")

(bind ?ship (make-instance of SHIP))
(bind ?rock (make-instance of ASTEROID))
(printout t (collide ?ship ?rock) crlf)
(printout t (collide ?rock ?rock) crlf)

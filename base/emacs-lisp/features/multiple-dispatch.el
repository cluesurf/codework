;;; -*- lexical-binding: t; -*-
(require 'cl-lib)
(require 'cl-generic)

(cl-defstruct asteroid)
(cl-defstruct ship)

(cl-defgeneric collide (a b))

(cl-defmethod collide ((_a ship) (_b asteroid))
  "shield hit")

(cl-defmethod collide ((_a asteroid) (_b ship))
  "shield hit")

(cl-defmethod collide ((_a asteroid) (_b asteroid))
  "bounce")

(cl-defmethod collide ((_a ship) (_b ship))
  "dock")

(princ (format "%s\n" (collide (make-ship) (make-asteroid))))
(princ (format "%s\n" (collide (make-asteroid) (make-asteroid))))

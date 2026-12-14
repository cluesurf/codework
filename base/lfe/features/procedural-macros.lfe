(defmodule procedural-macros
  (export (point-get-x 1) (point-get-y 1) (demo 0)))

(defmacro make-getters
  ((cons name fields)
   (let ((getters
           (lists:map
             (lambda (field)
               (let ((getter (list_to_atom
                               (lists:concat (list name "-get-" field)))))
                 `(defun ,getter (instance)
                    (maps:get ',field instance))))
             fields)))
     `(progn ,@getters))))

(make-getters point x y)

(defun demo ()
  (let ((pt (map 'x 3 'y 8)))
    (tuple (point-get-x pt)
           (point-get-y pt))))

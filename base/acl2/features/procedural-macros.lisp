(in-package "ACL2")

(defun build-getter-defuns (type-name fields index)
  (if (endp fields)
      nil
      (let* ((field (car fields))
             (fn-name (intern-in-package-of-symbol
                       (concatenate 'string
                                    (symbol-name type-name)
                                    "-GET-"
                                    (symbol-name field))
                       type-name)))
        (cons `(defun ,fn-name (obj) (nth ,index obj))
              (build-getter-defuns type-name (cdr fields) (+ index 1))))))

(defmacro make-getters (type-name fields)
  (cons 'progn (build-getter-defuns type-name fields 0)))

(make-getters point (x y))

(defthm generated-getters-work
  (and (equal (point-get-x '(3 8)) 3)
       (equal (point-get-y '(3 8)) 8)))

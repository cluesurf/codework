(defgeneric area-by-kind (kind shape))

(defmethod area-by-kind ((kind (eql :circle)) shape)
  (let ((radius (getf shape :radius)))
    (* 3 radius radius)))

(defmethod area-by-kind ((kind (eql :square)) shape)
  (let ((side (getf shape :side)))
    (* side side)))

(defun area (shape)
  (area-by-kind (getf shape :kind) shape))

(format t "circle: ~A~%" (area '(:kind :circle :radius 2)))
(format t "square: ~A~%" (area '(:kind :square :side 5)))

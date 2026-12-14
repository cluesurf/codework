(defstruct (circle (:constructor make-circle (radius)))
  radius)

(defstruct (rectangle (:constructor make-rectangle (width height)))
  width height)

(defun area (shape)
  (etypecase shape
    (circle (* pi (circle-radius shape) (circle-radius shape)))
    (rectangle (* (rectangle-width shape) (rectangle-height shape)))))

(list (area (make-circle 2.0d0))
      (area (make-rectangle 3.0d0 4.0d0)))

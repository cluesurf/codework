(let ((bin #b101010)
      (oct #o52)
      (hex #x2A))
  (format (standard-output) "~D ~D ~D equal: ~A~%"
          bin oct hex (and (= bin oct) (= oct hex))))

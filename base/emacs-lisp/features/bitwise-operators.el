;;; -*- lexical-binding: t; -*-

(let ((mask-a #b1100)
      (mask-b #b1010))
  (princ (format "and=%d or=%d xor=%d not4=%d\n"
                 (logand mask-a mask-b)
                 (logior mask-a mask-b)
                 (logxor mask-a mask-b)
                 (logand (lognot mask-a) #b1111))))

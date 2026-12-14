;;; -*- lexical-binding: t; -*-

(let ((left-shift (ash 3 2))
      (arithmetic-right (ash -16 -2))
      (logical-right-32 (ash (logand -16 #xffffffff) -2)))
  (princ (format "left=%d arithmetic-right=%d logical-right-32=%d\n"
                 left-shift arithmetic-right logical-right-32)))

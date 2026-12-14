(defmodule bitstring-construction
  (export (pack 3) (demo 0)))

(defun pack (version flags length)
  (binary (version (size 4))
          (flags (size 4))
          (length (size 8))))

(defun demo ()
  (let ((header (pack 6 3 42)))
    (tuple (binary_to_list header)
           (bit_size header))))

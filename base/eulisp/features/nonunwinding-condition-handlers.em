(defmodule condition-handlers
  (syntax (syntax-0)
   import (level-0)
   export (check-disk))

  (defcondition <low-disk> <condition>
    ((free-mb accessor: low-disk-free-mb keyword: free-mb:)))

  (defun check-disk (free-mb)
    (when (< free-mb 50)
      (signal (make <low-disk> free-mb: free-mb)
              (lambda (res) res)))
    'continued)

  (with-handler
    (lambda (c resume)
      (print (fmt "warn: ~a" (low-disk-free-mb c)))
      (resume t))
    (print (check-disk 12))))

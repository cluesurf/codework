(in-package "ACL2")
(include-book "centaur/fty/top" :dir :system)
(include-book "std/strings/decimal" :dir :system)

(fty::defprod book
  ((title stringp :default "")
   (pages natp :default 0)))

(defun book-summary (b)
  (declare (xargs :guard (book-p b)))
  (concatenate 'string
               (book->title b)
               " ("
               (str::natstr (book->pages b))
               " pages)"))

(defthm book-summary-sample
  (equal (book-summary (make-book :title "SICP" :pages 657))
         "SICP (657 pages)"))

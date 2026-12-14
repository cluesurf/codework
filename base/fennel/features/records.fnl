(fn make-book [title pages]
  (setmetatable {}
    {:__index {: title : pages}
     :__newindex (fn [] (error "Book record is immutable"))}))

(fn format-book [book]
  (string.format "%s (%d pages)" book.title book.pages))

(local book (make-book "SICP" 657))
(print (format-book book))

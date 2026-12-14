(defn make-book [title pages]
  {:title title :pages pages})

(defn summarize-book [book]
  (string/format "%s (%d pages)" (book :title) (book :pages)))

(def book (make-book "SICP" 657))
(print (summarize-book book)) # SICP (657 pages)

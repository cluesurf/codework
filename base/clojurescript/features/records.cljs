(defrecord Book [title pages])

(defn summarize-book [book]
  (str (:title book) " (" (:pages book) " pages)"))

(def sicp (->Book "SICP" 657))
(assert (= (summarize-book sicp) "SICP (657 pages)"))

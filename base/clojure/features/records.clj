(defrecord Book [title pages])

(defn summarize [{:keys [title pages]}]
  (str title " (" pages " pages)"))

(def book (->Book "SICP" 657))

(println (summarize book)) ; => SICP (657 pages)

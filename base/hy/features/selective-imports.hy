(import stats [min max])

(defn summarize-bounds [first second]
  ; Only min and max are imported from stats; stats.abs is not imported.
  #((min first second) (max first second)))

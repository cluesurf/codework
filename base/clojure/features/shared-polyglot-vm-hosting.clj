(ns interop-demo
  (:import [java.util ArrayList]))

(let [items (ArrayList.)]
  (.add items "alpha")
  (.add items "beta")
  (println (.size items))) ; => 2

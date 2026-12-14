(ns app.worker)

;; Preserved across live hot-reloads in Figwheel and shadow-cljs
(defonce state (atom {:count 5}))

;; Version 1 adds 1; after hot reload, version 2 replaces this fn to add 10
(defn handle-request! [delta]
  (swap! state update :count + delta))

;; Reloaded handler runs against the preserved state {:count 5} -> 15
(assert (= (:count (handle-request! 10)) 15))

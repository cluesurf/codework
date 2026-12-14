;; Electric Clojure splits one namespace into JVM server and browser client tiers,
;; generating the RPC boundary across (e/server ...) and (e/client ...).
(ns tierless-pricing
  (:require [hyperfiddle.electric :as e]))

(def catalog {"book" 15 "pen" 4})

(defn lookup-price [sku]
  (get catalog sku 0))

(e/defn display-total [sku quantity]
  (e/client
    (let [unit-price (e/server (lookup-price sku))]
      (* unit-price quantity))))

;; Invoking (display-total "book" 2) from the client returns 30.

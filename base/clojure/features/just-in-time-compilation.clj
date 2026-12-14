(ns jit-demo
  (:import [java.lang.management ManagementFactory]))

(defn sum-step ^long [^long limit]
  (loop [i 1
         total 0]
    (if (> i limit)
      total
      (recur (unchecked-inc i) (unchecked-add total i)))))

;; Warm up so HotSpot compiles the loop to native machine code.
(dotimes [_ 1000]
  (sum-step 1000))

(let [compiler-bean (ManagementFactory/getCompilationMXBean)]
  (println (sum-step 100000)) ; => 5000050000
  (println (.getName compiler-bean)
           (str (.getTotalCompilationTime compiler-bean) "ms")))

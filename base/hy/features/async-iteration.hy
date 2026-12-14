(import asyncio)

(defn :async count-up [limit]
  (for [number (range 1 (+ limit 1))]
    (await (asyncio.sleep 0))
    (yield number)))

(defn :async sum-async-stream [limit]
  (setv total 0)
  (for [:async item (count-up limit)]
    (+= total item))
  total)

(print (asyncio.run (sum-async-stream 3))) ; => 6
(print (asyncio.run (sum-async-stream 0))) ; => 0

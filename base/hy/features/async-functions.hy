(import asyncio)

(defn :async fetch-greeting [name]
  (await (asyncio.sleep 0))
  f"Hello, {name}!")

(print (asyncio.run (fetch-greeting "Ada"))) ; => Hello, Ada!

(defn format-price [amount * [currency "USD"] [round-digits 2]]
  (setv formatted (format amount f".{round-digits}f"))
  f"{currency} {formatted}")

(print (format-price 19.95 :currency "EUR")) ; => EUR 19.95

(try
  (format-price 19.95 "EUR")
  (except [error TypeError]
    (print f"rejected: {error}")))

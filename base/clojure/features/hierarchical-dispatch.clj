(ns account-dispatch)

(def accounts
  (-> (make-hierarchy)
      (derive ::savings ::account)
      (derive ::checking ::account)))

(defmulti fee identity :hierarchy #'accounts)

(defmethod fee ::account [_] 5)
(defmethod fee ::savings [_] 0)

(println (fee ::savings))  ; => 0
(println (fee ::checking)) ; => 5

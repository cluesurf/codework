(def session-environment (make-env root-env))
(put session-environment 'session-counter @{:value 42})

(spit "snap.jimage" (make-image session-environment))

(def restored-environment (load-image (slurp "snap.jimage")))
(def restored-counter (get-in restored-environment ['session-counter :value]))

(print restored-counter) # 42

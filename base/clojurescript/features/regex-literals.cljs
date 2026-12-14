(def semver #"^\d+\.\d+\.\d+$")

(assert (true? (boolean (re-matches semver "1.4.2"))))
(assert (false? (boolean (re-matches semver "v1.4"))))

; Akku.manifest:
; (import (akku format manifest))
; (akku-package ("hello-demo" "0.1.0")
;   (synopsis "Minimal Scheme demo package")
;   (authors "Example Author")
;   (license "MIT")
;   (depends ("chez-srfi" ">=0.0.0-akku <1.0.0")))
;
; Install dependencies and build: akku install
(import (scheme base)
        (scheme write))

(display "hello-demo")
(newline)

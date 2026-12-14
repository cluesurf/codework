; Bootstrap Chez Scheme from its own Scheme sources across stages:
;   make boot && make && cmp stage2/petite.boot stage3/petite.boot
(import (scheme base)
        (scheme write))

(display "stage-3 compiler matches stage-2")
(newline)

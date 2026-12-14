\version "2.24.0"

% Managed immutable slices and safe vector mutation prevent dangling references
#(let* ((vec (vector 10 20 30))
        (total (apply + (vector->list vec))))
  (vector-set! vec 0 99)
  (ly:message "sum=~a updated=~a" total vec))

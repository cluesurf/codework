\version "2.24.0"

#(use-modules (rnrs bytevectors))

#(let ((small (make-bytevector 1))
       (port  (make-bytevector 2))
       (cnt   (make-bytevector 8)))
  (bytevector-s8-set! small 0 127)
  (bytevector-u16-native-set! port 0 65535)
  (bytevector-s64-native-set! cnt 0 1000000000000)
  (ly:message "bytes=~a,~a,~a"
    (bytevector-length small) (bytevector-length port) (bytevector-length cnt)))

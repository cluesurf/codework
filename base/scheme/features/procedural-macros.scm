(import (rnrs))

(define-syntax define-record-with-getters
  (lambda (syntax-form)
    (syntax-case syntax-form ()
      ((_ type-name (field ...))
       (let* ((type-text (symbol->string (syntax->datum #'type-name)))
              (constructor-name
                (datum->syntax #'type-name
                  (string->symbol (string-append "make-" type-text))))
              (predicate-name
                (datum->syntax #'type-name
                  (string->symbol (string-append type-text "?"))))
              (getters
                (map (lambda (field-symbol)
                       (datum->syntax #'type-name
                         (string->symbol
                           (string-append type-text "-get-"
                             (symbol->string field-symbol)))))
                     (syntax->datum #'(field ...)))))
         (with-syntax ((maker constructor-name)
                       (predicate predicate-name)
                       ((getter ...) getters))
           #'(define-record-type (type-name maker predicate)
               (fields (immutable field getter) ...))))))))

(define-record-with-getters point (x y))

(define sample-point (make-point 3 8))
(display (point-get-x sample-point))
(newline)
(display (point-get-y sample-point))
(newline)

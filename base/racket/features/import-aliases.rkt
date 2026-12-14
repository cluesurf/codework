#lang racket

(module json-parser racket/base
  (provide parse)
  (define (parse _text) "json_ok"))

(module toml-parser racket/base
  (provide parse)
  (define (parse _text) "toml_ok"))

(require (rename-in (submod "." json-parser) [parse parse-json])
         (rename-in (submod "." toml-parser) [parse parse-toml]))

(displayln (parse-json "{}"))
(displayln (parse-toml "a = 1"))

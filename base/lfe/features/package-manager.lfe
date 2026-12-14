;; rebar.config:
;; {deps, [{lfe, "2.1.4"}]}.
;; {plugins, [{rebar3_lfe, "0.4.6"}]}.
;; {provider_hooks, [{pre, [{compile, {lfe, compile}}]}]}.
;;
;; src/hello-demo.app.src:
;; {application, 'hello-demo', [
;;   {description, "hello-demo"},
;;   {vsn, "0.1.0"},
;;   {applications, [kernel, stdlib, lfe]}
;; ]}.
;;
;; Build cleanly with: rebar3 lfe compile
(defmodule hello-demo
  (export (main 0)))

(defun main ()
  (io:format "hello-demo~n"))

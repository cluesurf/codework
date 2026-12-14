;; LFE, Erlang, Elixir, and Gleam share the BEAM VM and invoke each other's
;; compiled modules directly with zero serialization overhead.
(defmodule shared-polyglot-vm-hosting
  (export (demo 0)))

(defun demo ()
  (let* ((set0 (Elixir.MapSet:new))
         (set1 (Elixir.MapSet:put set0 #B("alpha")))
         (set2 (Elixir.MapSet:put set1 #B("beta"))))
    (Elixir.MapSet:size set2)))

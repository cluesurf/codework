(defmodule supervision-trees
  (behaviour supervisor)
  (export (init 1) (start-worker 0) (crash-and-recover-worker 0)))

(defun init (_args)
  (let ((sup-flags (map 'strategy 'one_for_one 'intensity 3 'period 5))
        (child (map 'id 'counter-worker
                    'start (tuple 'supervision-trees 'start-worker '())
                    'restart 'permanent 'type 'worker)))
    (tuple 'ok (tuple sup-flags (list child)))))

(defun start-worker ()
  (tuple 'ok (spawn_link (lambda () (worker-loop 0)))))

(defun worker-loop (state)
  (receive
    ((tuple 'get from) (! from (tuple 'state state)) (worker-loop state))
    ('crash (exit 'boom))))

(defun crash-and-recover-worker ()
  (let* (((tuple 'ok sup) (supervisor:start_link 'supervision-trees '()))
         ((list (tuple 'counter-worker old-pid 'worker _)) (supervisor:which_children sup))
         (ref (monitor 'process old-pid)))
    (! old-pid 'crash)
    (receive ((tuple 'DOWN r 'process pid _) (when (=:= r ref) (=:= pid old-pid)) 'ok))
    (let (((list (tuple 'counter-worker new-pid 'worker _)) (supervisor:which_children sup)))
      (! new-pid (tuple 'get (self)))
      (map 'restarted (=/= new-pid old-pid) 'state (receive ((tuple 'state s) s))))))

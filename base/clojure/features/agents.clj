(defn run-agent-adds [first-delta second-delta]
  (let [counter (agent 0)]
    (send counter + first-delta)
    (send counter + second-delta)
    (await counter)
    @counter))

(println (run-agent-adds 5 7)) ; => 12
(shutdown-agents)

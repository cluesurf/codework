breed [ workers worker ]
workers-own [ state ]

to-report run-agent-updates
  clear-all
  create-workers 1 [ set state 0 ]
  ask workers [ set state state + 5 ]
  ask workers [ set state state + 7 ]
  report [ state ] of one-of workers
end

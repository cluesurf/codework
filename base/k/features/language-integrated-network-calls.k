/ K4 integrates TCP IPC handles directly in syntax: open via 3:, invoke handle as verb.
connectStatus:{[] 3:`:localhost:5010}
fetchHealth:{[statusClient]
  @[statusClient; "/health"; {"network error: ",x}]}

/ Simulated local endpoint matching the same unary remote-call interface:
mockClient:{[path] $[path~"/health"; "ok"; '"not found"]}
fetchHealth mockClient   / "ok"

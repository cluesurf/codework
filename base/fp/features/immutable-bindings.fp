# Named definitions are constant functions that cannot be reassigned
Def port = ~8080
Def nextPort = + o [port, ~1]

# Reassigning port is rejected; derive a new definition instead
[port, nextPort] : <>

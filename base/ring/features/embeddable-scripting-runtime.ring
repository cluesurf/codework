// Execute a snippet in an isolated Ring VM state and read back its result
state = ring_state_init()
ring_state_runcode(state, "answer = 6 * 7")
varInfo = ring_state_findvar(state, "answer")
see varInfo[3] + nl
ring_state_delete(state)

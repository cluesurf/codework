(import collections [deque])

(setv items (deque))
(.append items "alpha")
(.append items "beta")

(print (len items)) ; => 2

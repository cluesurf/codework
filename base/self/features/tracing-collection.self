"Reachable chain survives memory gc while unreachable orphan cycle is reclaimed"
(| parent* = traits oddball.
   node = (| parent* = traits clonable. next <- nil. |).
   demo = (
       | head = node copy. middle = node copy. tail = node copy. |
       head next: middle.
       middle next: tail.
       [ | a = node copy. b = node copy. | a next: b. b next: a ] value.
       memory gc.
       head next next == tail
   ).
|)

/* ooREXX reclaims unreachable object cycles via mark-and-sweep GC */
head = .Node~new("head", .Node~new("middle", .Node~new("tail", .nil)))

orphan_a = .Node~new("orphanA", .nil)
orphan_b = .Node~new("orphanB", orphan_a)
orphan_a~next = orphan_b

weak_a = .WeakReference~new(orphan_a)
weak_b = .WeakReference~new(orphan_b)
drop orphan_a orphan_b

do iteration = 1 to 20000
  scratch = .array~new(16)
end

say head~next~next~value
say (weak_a~value == .nil) (weak_b~value == .nil)
exit 0

::class Node
::attribute value
::attribute next
::method init
  expose value next
  use strict arg value, next

tracked = setmetatable {}, {__mode: "v"}
head = {name: "head", next: {name: "middle", next: {name: "tail"}}}
tracked.live = head.next.next

do
  orphan_a, orphan_b = {}, {}
  orphan_a.peer, orphan_b.peer = orphan_b, orphan_a
  tracked.dead = orphan_a

collectgarbage "collect"
print tracked.live ~= nil, tracked.dead == nil

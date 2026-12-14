--!strict
type ChainNode = { value: string, next: ChainNode? }
type CycleNode = { value: string, peer: CycleNode? }

local weakProbe: { [string]: CycleNode? } = setmetatable({}, { __mode = "v" }) :: any

local head: ChainNode = {
  value = "head",
  next = { value = "middle", next = { value = "tail" } },
}

do
  local orphanA: CycleNode = { value = "a" }
  local orphanB: CycleNode = { value = "b", peer = orphanA }
  orphanA.peer = orphanB
  weakProbe.a = orphanA
  weakProbe.b = orphanB
end

-- Luau's incremental tracing collector preserves reachable chains and reclaims cycles.
local tail = if head.next and head.next.next then head.next.next.value else ""
assert(tail == "tail")
print(tail, collectgarbage("count") > 0, weakProbe.a, weakProbe.b)

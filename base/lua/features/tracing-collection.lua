local weak_probe = setmetatable({}, { __mode = "v" })

local head = {
  value = "head",
  next = { value = "middle", next = { value = "tail" } },
}

do
  local orphan_a = { value = "a" }
  local orphan_b = { value = "b", peer = orphan_a }
  orphan_a.peer = orphan_b
  weak_probe.a = orphan_a
  weak_probe.b = orphan_b
end

collectgarbage("collect")
print(head.next.next.value)
print(weak_probe.a, weak_probe.b)

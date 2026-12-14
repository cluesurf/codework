--!strict
type IntList =
  { kind: "empty" }
  | { kind: "cons", head: number, tail: IntList }

local EMPTY: IntList = { kind = "empty" }

local function cons(head: number, tail: IntList): IntList
  return { kind = "cons", head = head, tail = tail }
end

local function sumList(list: IntList): number
  if list.kind == "empty" then
    return 0
  end
  return list.head + sumList(list.tail)
end

local numbers = cons(1, cons(2, cons(3, EMPTY)))
assert(sumList(numbers) == 6 and sumList(EMPTY) == 0)
print(sumList(numbers), sumList(EMPTY))

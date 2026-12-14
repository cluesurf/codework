-- The Dhall runtime reclaims unreachable temporary records via tracing GC
-- while keeping reachable chains intact.
let Tail = { value : Text }

let Middle = { value : Text, next : Tail }

let Head = { value : Text, next : Middle }

let head
    : Head
    = let unreachableDraft = { value = "orphan", count = 99 }
      in  { value = "head"
          , next = { value = "middle", next = { value = "tail" } }
          }

let _ = assert : head.next.next.value === "tail"

in  head

let pairIdentity = () => {
  let id = x => x
  (id(42), id("ok"))
}

let pair = pairIdentity()
assert(pair == (42, "ok"))
Console.log(pair)

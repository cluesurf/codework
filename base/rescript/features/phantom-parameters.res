type userTag
type orderTag

@unboxed
type taggedId<'tag> = TaggedId(int)

let findUser = (TaggedId(value): taggedId<userTag>): string =>
  `user#${Int.toString(value)}`

let userId: taggedId<userTag> = TaggedId(7)
let orderId: taggedId<orderTag> = TaggedId(7)
ignore(orderId)
// `findUser(orderId)` fails at compile time: expected `taggedId<userTag>`.

let found = findUser(userId)
assert(found == "user#7")
Console.log(found)

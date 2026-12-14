type UserTag = interface end
type OrderTag = interface end

[<Struct>]
type TaggedId<'Tag> = TaggedId of int

let findUser (TaggedId value: TaggedId<UserTag>) =
    $"user#{value}"

let userId: TaggedId<UserTag> = TaggedId 7
let orderId: TaggedId<OrderTag> = TaggedId 7

printfn "%s" (findUser userId)
ignore orderId
// findUser orderId // compile error: expected TaggedId<UserTag>

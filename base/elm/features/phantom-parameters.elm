module PhantomParameters exposing (OrderTag, TaggedId, UserTag, findUser, orderId, sample, userId)


type UserTag = UserTag
type OrderTag = OrderTag
type TaggedId tag = TaggedId Int


userId : Int -> TaggedId UserTag
userId = TaggedId


orderId : Int -> TaggedId OrderTag
orderId = TaggedId


findUser : TaggedId UserTag -> String
findUser (TaggedId value) =
    "user#" ++ String.fromInt value


-- Passing `orderId 7` to `findUser` fails at compile time.
sample : String
sample =
    findUser (userId 7)

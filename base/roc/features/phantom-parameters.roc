module [TaggedId, UserTag, OrderTag, user_id, order_id, find_user]

UserTag : [UserTag]
OrderTag : [OrderTag]

# Phantom type parameter `tag` adds zero runtime fields while separating ID types.
TaggedId tag := U64

user_id : U64 -> TaggedId UserTag
user_id = |value| @TaggedId(value)

order_id : U64 -> TaggedId OrderTag
order_id = |value| @TaggedId(value)

find_user : TaggedId UserTag -> Str
find_user = |@TaggedId(value)|
    "user#$(Num.to_str(value))"

# `find_user(order_id(7))` fails at compile time: expected `TaggedId UserTag`.
expect find_user(user_id(7)) == "user#7"

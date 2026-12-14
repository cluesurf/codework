import Base

type UserTag:
  case MkUserTag:

type OrderTag:
  case MkOrderTag:

type TaggedId(-Tag: Type):
  case MkTaggedId:
    value: U64

def find_user(id: TaggedId(UserTag)) -> String:
  match id:
    case MkTaggedId{value}:
      "user#" ++ U64.to_string(value)

def main() -> String:
  user_id = (MkTaggedId{7} : TaggedId(UserTag))
  # Passing `TaggedId(OrderTag)` to `find_user` fails at compile time.
  find_user(user_id)

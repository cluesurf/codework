// Nominal inline value struct unboxed at runtime and distinct from int
struct UserId:
    raw: int

def is_admin(id: UserId) -> bool:
    return id.raw == 1

assert is_admin(UserId { 1 })
assert not is_admin(UserId { 42 })
// is_admin(1)  // compile error: int is not UserId

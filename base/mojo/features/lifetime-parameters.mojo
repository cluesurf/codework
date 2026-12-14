fn longest[
    origin: ImmutOrigin,
](first: StringSlice[origin], second: StringSlice[origin]) -> StringSlice[origin]:
    if len(first) >= len(second):
        return first
    return second


fn main():
    var first = String("ada")
    var second = String("lovelace")
    print(longest(first.as_string_slice(), second.as_string_slice()))

# Underscore separators group digits visually without changing the Integer value.
one_million = 1_000_000
plain_million = 1000000

assert one_million == plain_million
print(one_million, one_million == plain_million)

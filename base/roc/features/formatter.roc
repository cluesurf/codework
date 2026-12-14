# Format deterministically into canonical Roc style with: roc format formatter.roc
module [greet]

greet : Str -> Str
greet = |name|
    "Hello, $(name)!"

expect greet("Ada") == "Hello, Ada!"

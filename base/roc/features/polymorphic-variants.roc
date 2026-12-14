module [code_for, wide_handler]

# Ad-hoc tag union inferred directly from tag usage with no shared enum declaration.
code_for : [Red, Blue] -> I64
code_for = |color|
    when color is
        Red -> 1
        Blue -> 2

wide_handler : [Red, Blue, Green] -> Str
wide_handler = |color|
    when color is
        Red -> "warm"
        Blue | Green -> "cool"

primary : [Red, Blue]
primary = Blue

expect code_for(Red) == 1
expect wide_handler(primary) == "cool"

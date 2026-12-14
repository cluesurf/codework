module [second_value]

second_value : (a, b) -> b
second_value = |(_, second)| second

expect second_value((10, 42)) == 42
expect second_value(("skip", "keep")) == "keep"

module [doubled_value]

doubled_value : I64
doubled_value =
    value = "42"
    when Result.with_default(Str.to_i64(value), 0) is
        value ->
            when value * 2 is
                value -> value

expect doubled_value == 84

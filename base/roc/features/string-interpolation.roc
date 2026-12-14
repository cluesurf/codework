module [format_status]

format_status : Str, U64 -> Str
format_status = |name, unread_count|
    "Hello, $(name) ($(Num.to_str(unread_count)) unread)"

expect format_status("Ada", 3) == "Hello, Ada (3 unread)"

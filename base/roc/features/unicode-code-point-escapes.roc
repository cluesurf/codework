module [badge]

# Roc decodes BMP and astral Unicode scalar escapes written as \u(hex).
badge : Str
badge = "\u(03BB) \u(1F680)"

expect badge == "λ 🚀"
expect Str.count_utf8_bytes(badge) == 7

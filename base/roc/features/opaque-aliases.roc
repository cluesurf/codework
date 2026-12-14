module [Token, issue_token, token_prefix]

# Opaque type hides the `Str` representation from outside this module.
Token := Str

issue_token : Str -> Token
issue_token = |raw|
    @Token(raw)

token_prefix : Token -> Str
token_prefix = |@Token(raw)|
    raw
    |> Str.to_utf8
    |> List.take_first(3)
    |> Str.from_utf8
    |> Result.with_default("")

# Outside callers cannot pass `"abc123"` directly to `token_prefix`.
expect token_prefix(issue_token("abc123")) == "abc"

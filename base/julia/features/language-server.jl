# LanguageServer.jl provides LSP hover signatures, diagnostics, and go-to-definition:
# julia --project -e 'using LanguageServer; runserver()'
# Hover on `greet` reports: greet(name::String) -> String

function greet(name::String)::String
    return "Hello, $(name)!"
end

println(greet("Ada"))

using JuliaFormatter

unformatted = """
function greet(name)
"Hello, \$(name)!"
end
"""

formatted = format_text(unformatted)
println(formatted)

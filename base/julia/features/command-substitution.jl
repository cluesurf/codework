function build_greeting()::String
    captured = readchomp(`echo hello`)
    return "$(captured) world"
end

println(build_greeting())

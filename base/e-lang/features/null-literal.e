def display_name(nickname) :String {
    return if (nickname == null) { "guest" } else { nickname }
}

var nickname := null
println(display_name(nickname))
nickname := ""
println(display_name(nickname))

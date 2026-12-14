struct Dog end
struct Robot end

speak(::Dog)::String = "woof"
speak(::Robot)::String = "beep"

announce(speaker)::String = speak(speaker)

println("Dog -> ", announce(Dog()))
println("Robot -> ", announce(Robot()))

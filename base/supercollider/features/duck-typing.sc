Dog {
    speak { ^"woof" }
}

Robot {
    speak { ^"beep" }
}

// Usage:
// var announce = { |speaker| speaker.speak };
// [announce.value(Dog.new), announce.value(Robot.new)].postln;

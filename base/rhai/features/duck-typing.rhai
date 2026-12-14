fn announce(speaker) {
    speaker.speak()
}

let dog = #{ speak: || "woof" };
let robot = #{ speak: || "beep" };

print(announce(dog));   // woof
print(announce(robot)); // beep

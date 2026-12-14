interface Greeter {
    fn greet(self: &Self, name: string): string;
}

struct FriendlyGreeter {}

impl Greeter for FriendlyGreeter {
    fn greet(self: &FriendlyGreeter, name: string): string {
        return "Hello, " + name + "!";
    }
}

fn welcome(greeter: &Greeter): string {
    return greeter.greet("Ada");
}

const friendly = FriendlyGreeter{};
const message: string = welcome(&friendly);

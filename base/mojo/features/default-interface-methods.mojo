trait Greeter:
    fn name(self) -> String:
        pass

    fn welcome(self) -> String:
        return "Hello, " + self.name()


@fieldwise_init
struct PlainGreeter(Greeter, Copyable, Movable):
    var person: String
    fn name(self) -> String:
        return self.person


@fieldwise_init
struct FormalGreeter(Greeter, Copyable, Movable):
    var person: String
    fn name(self) -> String:
        return self.person
    fn welcome(self) -> String:
        return "Greetings, Dr. " + self.name()


fn main():
    print(PlainGreeter("Mia").welcome())
    print(FormalGreeter("Mia").welcome())

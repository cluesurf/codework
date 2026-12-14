message Increment {}
message GetCount {}

contract Counter {
    count: Int as uint32 = 0;

    receive(msg: Increment) {
        self.count += 1;
    }

    receive(msg: GetCount) {
        self.reply(self.count.toString().asComment());
    }

    get fun value(): Int {
        return self.count;
    }
}

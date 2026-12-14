message Increment {
    delta: Int as uint32;
}

contract Counter {
    value: Int as uint32 = 0;

    receive(msg: Increment) {
        self.value += msg.delta;
    }

    get fun current(): Int {
        return self.value;
    }
}

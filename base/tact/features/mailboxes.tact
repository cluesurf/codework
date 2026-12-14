message WorkItem {
    label: String;
    value: Int as uint32;
}

contract Worker {
    len: Int as uint32 = 0;
    drained: map<Int, Int>;

    receive(msg: WorkItem) {
        self.drained.set(self.len, msg.value);
        self.len += 1;
    }

    get fun items(): map<Int, Int> {
        return self.drained;
    }
}

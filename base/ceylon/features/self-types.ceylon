interface Named {
    shared formal String name;
}

interface Loggable<Self> of Self
        given Self satisfies Named & Loggable<Self> {
    shared String formatLog() {
        Self self = this;
        return "[``self.name``] ready";
    }
}

class Service(shared actual String name)
        satisfies Named & Loggable<Service> {}

// class Orphan() satisfies Loggable<Orphan> {} // Compile-time self-type error

shared void run() {
    print(Service("api").formatLog());
}

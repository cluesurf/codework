enum Unit {
    Unit;
}

class Main {
    static function recordPing():Unit {
        return Unit;
    }

    static function verifyUnit():Bool {
        final done = recordPing();
        return done == Unit;
    }

    static function main() {
        trace(verifyUnit());
    }
}

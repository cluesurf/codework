class Main {
    static function isWeekend(day:String):Bool {
        return switch (day) {
            case "Sat" | "Sun": true;
            case _: false;
        };
    }

    static function main() {
        trace(isWeekend("Sat"));
        trace(isWeekend("Sun"));
        trace(isWeekend("Mon"));
    }
}

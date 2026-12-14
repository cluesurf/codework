@:nullSafety(Strict)
class Main {
    static function findNick(id:Int):Null<String> {
        return id == 1 ? "ada" : null;
    }

    static function nickLength(id:Int):Int {
        final nick = findNick(id);
        return nick != null ? nick.length : 0;
    }

    static function main() {
        trace(nickLength(1));
        trace(nickLength(9));
    }
}

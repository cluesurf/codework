import haxe.ds.Option;

class EmailSplit {
    public static function unapply(input:String):Option<{user:String, domain:String}> {
        final at = input.indexOf("@");
        if (at <= 0 || at == input.length - 1) {
            return None;
        }
        return Some({user: input.substr(0, at), domain: input.substr(at + 1)});
    }
}

class Main {
    static function describe(input:String):String {
        return switch (input) {
            case EmailSplit.unapply(_) => Some({user: user, domain: domain}):
                '$user at $domain';
            case _:
                "not an email";
        };
    }

    static function main() {
        trace(describe("ada@clue.surf"));
        trace(describe("invalid"));
    }
}

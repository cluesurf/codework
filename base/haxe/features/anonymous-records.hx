class Main {
    static function formatSummary(entry:{name:String, score:Int}):String {
        return '${entry.name}: ${entry.score}';
    }

    static function main() {
        final summary = formatSummary({name: "Ada", score: 95});
        trace(summary);
    }
}

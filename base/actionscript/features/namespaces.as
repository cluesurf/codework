package demo {
    public namespace csv = "http://example.com/csv";
    public namespace tsv = "http://example.com/tsv";

    public class Formatter {
        csv function format(x:String):String { return x + ","; }
        tsv function format(x:String):String { return x + "\t"; }

        public static function main():void {
            var fmt:Formatter = new Formatter();
            trace(fmt.csv::format("Ada"), fmt.tsv::format("Ada"));
        }
    }
}

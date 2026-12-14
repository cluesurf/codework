#import "Basic";
#import "String";

csv :: struct {
    format :: (items: [] string) -> string {
        return join(..items, ",");
    }
}

tsv :: struct {
    format :: (items: [] string) -> string {
        return join(..items, "\t");
    }
}

main :: () {
    fields := string.["a", "b"];
    print("%\n", csv.format(fields));
    print("%\n", tsv.format(fields));
}

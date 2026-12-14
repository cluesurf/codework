[indent=4]

namespace Csv
    def format (x : string) : string
        return "%s,".printf (x)

namespace Tsv
    def format (x : string) : string
        return "%s\t".printf (x)

init
    print ("%s | %s", Csv.format ("ada"), Tsv.format ("ada"))

var csv: = (ns [&format~={|x| put "csv,"$x }])
var tsv: = (ns [&format~={|x| put "tsv\t"$x }])

fn main {
    put (csv:format 42) (tsv:format 42)
}

main

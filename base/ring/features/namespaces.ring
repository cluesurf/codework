package csv
    class Formatter
        func format(x)
            return x + ","

package tsv
    class Formatter
        func format(x)
            return x + char(9)

csvFmt = new csv.Formatter
tsvFmt = new tsv.Formatter
see csvFmt.format("item") + nl
see tsvFmt.format("item") + nl

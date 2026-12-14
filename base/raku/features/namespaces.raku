module Csv {
    our sub format(@items --> Str) {
        @items.join(',')
    }
}

module Tsv {
    our sub format(@items --> Str) {
        @items.join("\t")
    }
}

say Csv::format(<a b>);
say Tsv::format(<a b>);

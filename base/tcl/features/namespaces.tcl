namespace eval csv {
    proc format {x} { return [join $x ","] }
}

namespace eval tsv {
    proc format {x} { return [join $x "\t"] }
}

puts [csv::format {a b c}]
puts [tsv::format {a b c}]

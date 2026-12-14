package formats

class Csv {
    static String format(List<String> fields) {
        return fields.join(',')
    }
}

class Tsv {
    static String format(List<String> fields) {
        return fields.join('\t')
    }
}

def row = ['a', 'b']
assert Csv.format(row) == 'a,b'
assert Tsv.format(row) == 'a\tb'
println([Csv.format(row), Tsv.format(row)])

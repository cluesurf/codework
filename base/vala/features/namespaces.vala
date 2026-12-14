namespace Csv {
    public string format (string[] fields) {
        return string.joinv (",", fields);
    }
}

namespace Tsv {
    public string format (string[] fields) {
        return string.joinv ("\t", fields);
    }
}

void main () {
    string[] values = { "a", "b" };
    print ("%s\n", Csv.format (values));
    print ("%s\n", Tsv.format (values));
}

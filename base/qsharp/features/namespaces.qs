namespace Csv {
    function Format(fields : String[]) : String {
        return $"{fields[0]},{fields[1]}";
    }
}

namespace Tsv {
    function Format(fields : String[]) : String {
        return $"{fields[0]}\t{fields[1]}";
    }
}

namespace Example {
    @EntryPoint()
    function Main() : (String, String) {
        let row = ["a", "b"];
        return (Csv.Format(row), Tsv.Format(row));
    }
}

mod Csv {
    pub def format(fields: List[String]): String =
        List.join(",", fields)
}

mod Tsv {
    pub def format(fields: List[String]): String =
        List.join("\t", fields)
}

def main(): Unit \ IO =
    let row = List#{"a", "b"};
    println(Csv.format(row));
    println(Tsv.format(row))

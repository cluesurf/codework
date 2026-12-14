namespace csv {
   string Format(string x) { return "\"" + x + "\""; }
}

namespace tsv {
   string Format(string x) { return x + "\t"; }
}

void OnStart() {
   Print(csv::Format("price"), " | ", tsv::Format("price"));
}

namespace csv {
    string format(const string &in x) {
        return x + ",";
    }
}

namespace tsv {
    string format(const string &in x) {
        return x + "\t";
    }
}

void main() {
    print(csv::format("a") + " | " + tsv::format("a") + "\n");
}

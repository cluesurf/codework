class Csv {
    string format(array(string) fields) {
        return fields * ",";
    }
}

class Tsv {
    string format(array(string) fields) {
        return fields * "\t";
    }
}

class Formatter {
    inherit Csv : csv;
    inherit Tsv : tsv;

    void show() {
        array(string) columns = ({ "a", "b" });
        write("%s | %s\n", csv::format(columns), tsv::format(columns));
    }
}

int main() {
    Formatter()->show();
    return 0;
}

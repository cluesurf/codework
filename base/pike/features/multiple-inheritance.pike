class Printable {
    string print_label() {
        return "label";
    }
}

class Serializable {
    array(int) to_bytes() {
        return ({ 1, 2 });
    }
}

class Document {
    inherit Printable;
    inherit Serializable;
}

int main() {
    Document document = Document();
    write("%s %O\n", document->print_label(), document->to_bytes());
    return 0;
}

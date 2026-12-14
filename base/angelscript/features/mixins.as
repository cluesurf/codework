mixin class Timestamped {
    string tag(const string &in text) const {
        return "[2026] " + text;
    }
}

class Note : Timestamped {}
class Alert : Timestamped {}

void main() {
    Note note;
    Alert alert;
    print(note.tag("hello") + "\n");
    print(alert.tag("disk") + "\n");
}

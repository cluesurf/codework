role Timestamped {
    method tag(Str $text --> Str) {
        "[2026] $text"
    }
}

class Note  does Timestamped {}
class Alert does Timestamped {}

say Note.new.tag('hello');
say Alert.new.tag('disk');

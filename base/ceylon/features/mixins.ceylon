interface Timestamped {
    shared String tag(String text) => "[2026] ``text``";
}

class Note() satisfies Timestamped {}
class Alert() satisfies Timestamped {}

shared void run() {
    print(Note().tag("hello"));
    print(Alert().tag("disk"));
}

# Recipes compose mixins via inherit (<name>.bbclass) and Python mixin classes
inherit logging

python do_check_mixins() {
    class Timestamped:
        def tag(self, text):
            return "[2026] " + text

    class Note(Timestamped):
        category = "note"

    class Alert(Timestamped):
        category = "alert"

    assert Note().tag("hello") == "[2026] hello"
    assert Alert().tag("disk") == "[2026] disk"
}
addtask check_mixins

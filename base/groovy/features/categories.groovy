import groovy.lang.Category

@Category(String)
class Formatting {
    String shouted() {
        return "${this.toUpperCase()}!"
    }
}

use(Formatting) {
    assert 'hello'.shouted() == 'HELLO!'
    assert 'ready'.shouted() == 'READY!'
    println(['hello'.shouted(), 'ready'.shouted()])
}

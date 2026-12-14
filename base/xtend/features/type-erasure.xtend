class Box<T> {
    public val T value

    new(T value) {
        this.value = value
    }
}

class TypeErasure {
    def static boolean sameRuntimeBox() {
        val intBox = new Box<Integer>(1)
        val stringBox = new Box<String>("a")
        intBox.getClass() == stringBox.getClass()
    }

    def static void main(String[] args) {
        println(sameRuntimeBox()) // true
    }
}

import groovy.transform.CompileStatic

@CompileStatic
class Box<T> {
    final T value

    Box(T value) {
        this.value = value
    }
}

@CompileStatic
boolean sameRuntimeBox() {
    Box<Integer> intBox = new Box<Integer>(1)
    Box<String> stringBox = new Box<String>('a')
    return intBox.getClass() == stringBox.getClass()
}

assert sameRuntimeBox()
println sameRuntimeBox()

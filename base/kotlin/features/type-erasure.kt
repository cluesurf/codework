class Box<T>(val value: T)

fun sameRuntimeBox(): Boolean {
    val intBox = Box(1)
    val stringBox = Box("a")
    return intBox::class == stringBox::class
}

fun main() {
    println(sameRuntimeBox())
}

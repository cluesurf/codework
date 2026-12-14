class Box<T>(val value: T)

fun sameRuntimeBox(): Boolean {
    val intBox = Box<Int>(1)
    val textBox = Box<String>("a")
    return intBox::class == textBox::class
}

println(sameRuntimeBox())

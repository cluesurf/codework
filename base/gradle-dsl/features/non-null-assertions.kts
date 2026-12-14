fun requireUpper(text: String?): String = text!!.uppercase()

println(requireUpper("ada"))
try {
    requireUpper(null)
} catch (error: NullPointerException) {
    println("threw ${error::class.simpleName}")
}

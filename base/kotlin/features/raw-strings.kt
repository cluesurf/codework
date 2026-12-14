fun main() {
    val rawPath = """C:\users\ada\notes.txt"""
    println(rawPath)
    println(rawPath.count { it == '\\' })
}

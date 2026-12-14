class IndentStripping {
    def static String buildPoem() '''
        first
          second
    '''

    def static void main(String[] args) {
        val poem = buildPoem()
        val lines = poem.split("\\r?\\n").toList
        println(lines)                    // [first,   second]
        println(poem.startsWith("first")) // true
    }
}

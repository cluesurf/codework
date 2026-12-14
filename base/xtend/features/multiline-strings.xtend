class MultilineStrings {
    def static String address() '''
        Line 1
        Line 2
    '''

    def static void main(String[] args) {
        val text = address()
        val lines = text.split("\\r?\\n")
        println(lines.length) // 2
        println(text)
    }
}

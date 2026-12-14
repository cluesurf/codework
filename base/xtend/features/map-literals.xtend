class MapLiterals {
    static val ports = #{
        "http" -> 80,
        "https" -> 443,
        "ssh" -> 22
    }

    def static Integer lookupPort(String service) {
        ports.get(service)
    }

    def static void main(String[] args) {
        println(lookupPort("https")) // 443
        println(lookupPort("ssh"))   // 22
    }
}

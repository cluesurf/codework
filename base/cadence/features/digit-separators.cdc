access(all) fun main(): Bool {
    let oneMillion: Int = 1_000_000
    let plainMillion: Int = 1000000
    assert(oneMillion == plainMillion, message: "separator must not alter value")
    return oneMillion == plainMillion
}

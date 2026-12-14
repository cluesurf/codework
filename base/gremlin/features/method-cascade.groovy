class QueryBuilder {
    String table = ''
    int limit = 0
    void setTable(String name) { this.table = name }
    void setLimit(int count) { this.limit = count }
    String build() { "g.V().hasLabel('${table}').limit(${limit})" }
}

def query = new QueryBuilder().tap {
    setTable('users')
    setLimit(10)
}.build()
assert query == "g.V().hasLabel('users').limit(10)"

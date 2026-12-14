class QueryBuilder {
  String _table = '';
  int _limit = 0;

  void setTable(String table) {
    _table = table;
  }

  void setLimit(int limit) {
    _limit = limit;
  }

  String build() => 'SELECT * FROM $_table LIMIT $_limit';
}

String buildUserQuery() {
  return (QueryBuilder()
        ..setTable('users')
        ..setLimit(10))
      .build();
}

void main() {
  print(buildUserQuery());
}

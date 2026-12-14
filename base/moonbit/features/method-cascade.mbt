struct QueryBuilder {
  mut table : String
  mut limit : Int
}

fn QueryBuilder::new() -> QueryBuilder {
  { table: "", limit: 0 }
}

fn QueryBuilder::set_table(self : QueryBuilder, table : String) -> Unit {
  self.table = table
}

fn QueryBuilder::set_limit(self : QueryBuilder, limit : Int) -> Unit {
  self.limit = limit
}

fn QueryBuilder::build(self : QueryBuilder) -> String {
  "SELECT * FROM \{self.table} LIMIT \{self.limit}"
}

fn build_user_query() -> String {
  QueryBuilder::new()..set_table("users")..set_limit(10).build()
}

fn main {
  println(build_user_query())
}

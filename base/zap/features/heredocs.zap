pub struct Query {
  pub fn build_sql() -> String {
    sql = """
    SELECT id
    FROM users
    """
    sql
  }

  pub fn main(_args :: [String]) -> u8 {
    build_sql() |> IO.puts()
    0
  }
}

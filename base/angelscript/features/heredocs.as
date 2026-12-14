// AngelScript heredoc strings use triple double-quote (""") delimiters
void main() {
    string sql = """
SELECT id
FROM users
""";
    print(sql + "\n");
}

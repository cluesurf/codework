module net.connect
exports { @connect, @main }
imports { }
digest "0000000000000000"

fn @connect(host: str, port: i64, tls: bool) -> str {
bb0:
  cbr %tls bb_https bb_http
bb_https:
  ret str.format { fmt=const.str "https://{}:{}", a=%host, b=%port }
bb_http:
  ret str.format { fmt=const.str "http://{}:{}", a=%host, b=%port }
}

fn @main() -> str {
bb0:
  %url: str = call @connect { tls=const.bool true, port=const.i64 443, host=const.str "example.com" }
  ret %url
}

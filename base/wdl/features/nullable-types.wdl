version 1.1

workflow nick_length {
  input {
    Int id = 1
  }
  String? nick = if id == 1 then "ada" else None
  Int len = if defined(nick) then length(select_first([nick])) else 0

  output {
    Int nick_chars = len
  }
}

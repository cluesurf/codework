fn capitalize_word(word : String) -> String {
  if word.length() == 0 {
    return ""
  }
  let head = word.code_unit_at(0).to_int().unsafe_to_char().to_string().to_upper()
  head + word[1:].to_string()
}

fn trim_spaces(text : String) -> String {
  text.trim().to_string()
}

fn split_words(text : String) -> Array[String] {
  text.split(" ").map(fn(part) { part.to_string() }).collect()
}

fn capitalize_words(words : Array[String]) -> String {
  words.map(capitalize_word).join(" ")
}

fn normalize_name(raw : String) -> String {
  raw |> trim_spaces |> split_words |> capitalize_words
}

fn main {
  println(" ada lovelace " |> normalize_name)
}

fn main {
  let snippet =
    #|{
    #|  "path": "C:\bin\app"
    #|}
  println(snippet.contains("C:\\bin\\app"))
  println(snippet.contains("\"path\""))
}

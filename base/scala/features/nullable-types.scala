def findNick(id: Int): String | Null =
  if id == 1 then "ada" else null

def nickLength(id: Int): Int =
  findNick(id) match
    case null => 0
    case nick: String => nick.length

@main def run(): Unit =
  println(nickLength(1))
  println(nickLength(9))

let poem = """
    first
      second
    """

let lines = poem.split(separator: "\n").map(String.init)
print(lines)
print(poem.hasPrefix("first"))

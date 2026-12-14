{}
| .["apple"] += 1
| .["apple"] += 1
| .["pear"] += 1
| {
    apple: .["apple"],
    pear: .["pear"],
    banana: (.["banana"] // 0)
  }

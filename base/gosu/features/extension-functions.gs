uses java.util.Arrays

enhancement StringWordsEnhancement : String {
  function words() : List<String> {
    var trimmed = this.trim()
    if (trimmed.Empty) {
      return {}
    }
    return Arrays.asList(trimmed.split("\\s+"))
  }
}

var parts = "alpha beta gamma".words()
print(parts)
print(parts.Count)

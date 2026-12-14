module csv
  def format(x: String) -> String
    "\"#{x}\""
  end
end

module tsv
  def format(x: String) -> String
    "#{x}\t"
  end
end

def main() -> Void
  puts(csv.format("ada"))
  puts(tsv.format("ada"))
end

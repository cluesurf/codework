module Csv
  def self.format(items)
    items.join(",")
  end
end

module Tsv
  def self.format(items)
    items.join("\t")
  end
end

puts Csv.format(["a", "b"])
puts Tsv.format(["a", "b"])

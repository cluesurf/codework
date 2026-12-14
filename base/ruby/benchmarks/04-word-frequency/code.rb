def count_word_frequencies(raw, top_n)
  counts = Hash.new(0)
  total = 0

  raw.b.downcase(:ascii).scan(/[a-z]+/) do |word|
    counts[word] += 1
    total += 1
  end

  entries = counts.sort_by { |word, count| [-count, word] }
  [entries.first(top_n), total, counts.size]
end

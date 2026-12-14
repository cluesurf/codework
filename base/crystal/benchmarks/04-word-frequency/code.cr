def count_word_frequencies(raw : Bytes, top_n : Int32) : Tuple(Array(Tuple(String, Int64)), Int64, Int32)
  counts = Hash(String, Int64).new(0_i64)
  word = IO::Memory.new(64)
  total = 0_i64

  raw.each do |b|
    if b >= 97_u8 && b <= 122_u8
      word.write_byte(b)
    elsif b >= 65_u8 && b <= 90_u8
      word.write_byte(b + 32_u8)
    elsif word.size > 0
      counts[word.to_s] += 1_i64
      total += 1_i64
      word.clear
    end
  end

  if word.size > 0
    counts[word.to_s] += 1_i64
    total += 1_i64
  end

  entries = counts.to_a
  entries.sort! do |a, b|
    cmp = b[1] <=> a[1]
    cmp != 0 ? cmp : a[0] <=> b[0]
  end

  limit = Math.min(Math.max(0, top_n), entries.size)
  {entries[0, limit], total, counts.size}
end

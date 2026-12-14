def fibonacci
  Enumerator.new do |yielder|
    current = 0
    following = 1
    loop do
      yielder << current
      current, following = following, current + following
    end
  end
end

p fibonacci.take(6)

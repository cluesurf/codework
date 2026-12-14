# Enable Crystal's multithreaded work-stealing scheduler with:
# crystal build -Dpreview_mt work_stealing.cr
def send_square(value : Int32, results : Channel(Int32)) : Nil
  results.send(value * value)
end

def sum_squares_parallel(count : Int32) : Int32
  results = Channel(Int32).new(count)

  (1..count).each do |i|
    spawn send_square(i, results)
  end

  total = 0
  count.times { total += results.receive }
  total
end

puts sum_squares_parallel(16)
puts sum_squares_parallel(4)

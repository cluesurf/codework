# Uses Ruby's standard async gem for structured concurrency.
require "async"

def scoped_sum
  Sync do |task|
    first = task.async { 2 * 21 }
    second = task.async { 1 + 1 }
    first.wait + second.wait
  end
end

puts scoped_sum

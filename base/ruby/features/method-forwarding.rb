require "delegate"

class Worker
  def compute(value)
    value * 10
  end
end

class Proxy < SimpleDelegator
end

proxy = Proxy.new(Worker.new)
puts proxy.compute(4)

module LoudStrings
  refine String do
    def shout
      "#{upcase}!"
    end
  end
end

module CallerA
  using LoudStrings

  def self.run
    "hi".shout
  end
end

module CallerB
  def self.run
    "hi".shout
  rescue NoMethodError
    "NoMethodError"
  end
end

puts CallerA.run
puts CallerB.run

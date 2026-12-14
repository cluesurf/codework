class SigilSummary
  @@meta = {"active" => 1}

  def initialize
    @count = 2
    @scores = [10, 20]
  end

  def summarize : Int32
    @count + @scores.size
  end

  def active? : Bool
    @@meta["active"] == 1
  end
end

summary = SigilSummary.new
puts summary.summarize
puts summary.active?

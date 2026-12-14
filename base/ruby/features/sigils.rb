$count = 2

class SigilSummary
  @@meta = { active: 1 }

  def initialize
    @scores = [10, 20]
  end

  def summarize_sigils
    $count + @scores.length
  end

  def active_flag
    @@meta[:active]
  end
end

summary = SigilSummary.new
puts summary.summarize_sigils
puts summary.active_flag

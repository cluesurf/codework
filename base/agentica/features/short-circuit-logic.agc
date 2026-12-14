def safe_divides(divisor: Int, dividend: Int) -> Bool
  divisor != 0 && (dividend % divisor == 0)
end

def main() -> Void
  probe_count = 0
  probe_side_effect = ->() {
    probe_count = probe_count + 1
    true
  }
  divisible = safe_divides(0, 10)
  shorted = true || probe_side_effect()
  puts("divisible=#{divisible}, shorted=#{shorted}, probes=#{probe_count}")
end

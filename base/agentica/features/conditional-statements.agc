def record_sign(n: Int, log: List[String]) -> List[String]
  if n > 0
    log.push("pos")
  else
    if n == 0
      log.push("zero")
    else
      log.push("neg")
    end
  end
  log
end

def main() -> Void
  puts(record_sign(4, []))
end

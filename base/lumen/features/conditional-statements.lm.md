cell record_sign(n: Int, log: list[String]) -> list[String]
  let mut out = log
  if n > 0
    out = append(out, "pos")
  else if n == 0
    out = append(out, "zero")
  else
    out = append(out, "neg")
  end
  return out
end

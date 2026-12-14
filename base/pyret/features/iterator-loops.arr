words = [list: "ant", "bear", "cat"]

total-len = for fold(acc from 0, w from words):
  acc + string-length(w)
end

check:
  total-len is 10
end

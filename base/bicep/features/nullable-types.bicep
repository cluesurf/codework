func findNick(id int) string? => id == 1 ? 'ada' : null

func nickLength(id int) int =>
  findNick(id) == null ? 0 : length(findNick(id)!)

output foundLength int = nickLength(1)
output missingLength int = nickLength(9)

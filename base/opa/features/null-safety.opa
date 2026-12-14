function option(string) findCity(string code) {
  match (code) {
    case "BKY": { some: "Berkeley" }
    default: { none }
  }
}

function string cityOrUnknown(string code) {
  match (findCity(code)) {
    case { some: city }: city
    case { none }: "unknown"
  }
}

println(cityOrUnknown("BKY"));
println(cityOrUnknown("ZZZ"));

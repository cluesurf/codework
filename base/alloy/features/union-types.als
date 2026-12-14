fun formatId[id: Int + String]: String {
  id in Int implies "#42" else "@ada"
}

pred checkUnion {
  formatId[42] = "#42"
  formatId["ada"] = "@ada"
}

run checkUnion for 7 Int

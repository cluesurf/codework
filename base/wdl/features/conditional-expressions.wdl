version 1.1

workflow classify_temperature {
  input {
    Int temp = 22
  }
  String tier = if temp >= 30 then "hot" else if temp >= 15 then "mild" else "cold"

  output {
    String result = tier
  }
}

version 1.1

workflow resolve_city {
  input {
    String code = "ZZZ"
  }
  Map[String, String] cities = {"BKY": "Berkeley"}
  String? found = if code == "BKY" then cities["BKY"] else None

  output {
    String city = select_first([found, "unknown"])
  }
}

version 1.1

workflow display_name {
  String? nickname = None

  output {
    String shown = select_first([nickname, "guest"])
  }
}

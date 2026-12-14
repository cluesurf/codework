module Cities {
  fun findCity (code : String) : Maybe(String) {
    case code {
      "BKY" => Maybe.Just("Berkeley")
      => Maybe.Nothing
    }
  }

  fun lookup (code : String) : String {
    findCity(code)
    |> Maybe.withDefault("unknown")
  }
}

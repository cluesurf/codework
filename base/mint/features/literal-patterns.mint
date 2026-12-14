module HttpStatus {
  fun httpLabel (code : Number) : String {
    case code {
      200 => "ok"
      404 => "not found"
      500 => "server error"
      => "other"
    }
  }
}

// Parameter default value supplies "!" when punctuation is omitted
service GreetingService {
  string greet(
    1: required string name,
    2: string punctuation = "!",
  ),
}

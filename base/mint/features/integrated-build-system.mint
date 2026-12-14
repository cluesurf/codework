// Configured in mint.json (`"name": "greet-cli"`) and built with `mint build`.
component Main {
  fun greet (name : String) : String {
    "Hello, #{name}!"
  }

  fun render : Html {
    <main>greet("Ada")</main>
  }
}

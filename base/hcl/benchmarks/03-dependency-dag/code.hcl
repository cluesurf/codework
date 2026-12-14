pipeline "service_release" {
  order = ["compile", "test", "package"]

  stage "compile" {
    depends_on = []
    inputs     = ["src/main.c", "src/config.h"]
    outputs    = ["build/app.bin"]
    command    = "cc -O2 -o build/app.bin src/main.c"
  }

  stage "test" {
    depends_on = ["compile"]
    inputs     = ["build/app.bin", "tests/suite.json"]
    outputs    = ["build/test-report.json"]
    command    = "./build/app.bin --self-test tests/suite.json > build/test-report.json"
  }

  stage "package" {
    depends_on = ["compile", "test"]
    inputs     = ["build/app.bin", "build/test-report.json"]
    outputs    = ["dist/service-1.0.0.tar.gz"]
    command    = "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json"
  }
}

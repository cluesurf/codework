resource "terraform_data" "compile" {
  input = {
    stage      = "compile"
    depends_on = []
    inputs     = ["src/main.c", "src/config.h"]
    outputs    = ["build/app.bin"]
    command    = "cc -O2 -o build/app.bin src/main.c"
  }
}

resource "terraform_data" "test" {
  depends_on = [terraform_data.compile]

  input = {
    stage      = "test"
    depends_on = ["compile"]
    inputs     = concat(terraform_data.compile.input.outputs, ["tests/suite.json"])
    outputs    = ["build/test-report.json"]
    command    = "./build/app.bin --self-test tests/suite.json > build/test-report.json"
  }
}

resource "terraform_data" "package" {
  depends_on = [terraform_data.compile, terraform_data.test]

  input = {
    stage      = "package"
    depends_on = ["compile", "test"]
    inputs = concat(
      terraform_data.compile.input.outputs,
      terraform_data.test.input.outputs
    )
    outputs = ["dist/service-1.0.0.tar.gz"]
    command = "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json"
  }
}

output "dag" {
  value = {
    order = [
      terraform_data.compile.input.stage,
      terraform_data.test.input.stage,
      terraform_data.package.input.stage,
    ]
    stages = {
      compile = terraform_data.compile.input
      test    = terraform_data.test.input
      package = terraform_data.package.input
    }
  }
}

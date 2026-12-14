version 1.1

# Checked with: miniwdl check official-static-linter.wdl
workflow lint_target {
  input {
    Boolean flag = true
  }
  Int temp = 5
  Boolean redundant = (flag == true)
  output {
    Boolean active = redundant
  }
}

version 1.1

task circle_area_and_ieee754 {
  input {
    Float radius = 2.5
  }
  Float area = 3.141592653589793 * radius * radius
  command <<<
    python3 -c "import math; inf = float('inf'); nan = float('nan'); print(math.isinf(inf), nan != nan)"
  >>>
  output {
    Float result = area
    String ieee_flags = read_string(stdout())
  }
}

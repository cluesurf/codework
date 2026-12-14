def add_asm(a : UInt64, b : UInt64) : UInt64
  result = 0_u64
  {% if flag?(:x86_64) %}
    asm("addq $2, $0" : "=r"(result) : "0"(a), "r"(b))
  {% elsif flag?(:aarch64) %}
    asm("add $0, $1, $2" : "=r"(result) : "r"(a), "r"(b))
  {% else %}
    result = a + b
  {% end %}
  result
end

puts add_asm(19_u64, 23_u64)

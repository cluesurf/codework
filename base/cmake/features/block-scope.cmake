set(total 10)
block(PROPAGATE innerTotal)
  set(total 25)
  set(innerTotal "${total}")
endblock()

message(STATUS "inner=${innerTotal} outer=${total}") # inner=25 outer=10

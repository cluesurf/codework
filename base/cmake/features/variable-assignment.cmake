set(score 10)
math(EXPR score "${score} + 15")
set(score 40)
message(STATUS "${score}") # 40

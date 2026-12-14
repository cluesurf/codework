# Python's eval evaluates strings dynamically; sage_eval also preparses Sage syntax.
product_source = "6 * 7"
arithmetic_source = "10 + 5 * 2"

product_result = eval(product_source)
arithmetic_result = eval(arithmetic_source)

assert product_result == 42
assert arithmetic_result == 20
print(product_result, arithmetic_result)

String address = '''Line 1
Line 2'''

List<String> lines = address.readLines()
assert lines.size() == 2
assert lines == ['Line 1', 'Line 2']
println "${lines.size()} lines"

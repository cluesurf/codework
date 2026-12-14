import java.util.ArrayList

ArrayList<String> list = new ArrayList<>()
list.add('alpha')
list.add('beta')

assert list.size() == 2
assert list.get(0) == 'alpha'
println "${list} (size=${list.size()})"

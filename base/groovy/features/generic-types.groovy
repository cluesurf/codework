import groovy.transform.CompileStatic

@CompileStatic
<T> T firstOrDefault(List<T> items, T fallback) {
    return items.isEmpty() ? fallback : items.get(0)
}

assert firstOrDefault([10, 20], 0) == 10
assert firstOrDefault([] as List<String>, 'none') == 'none'
println([firstOrDefault([10, 20], 0), firstOrDefault([] as List<String>, 'none')])

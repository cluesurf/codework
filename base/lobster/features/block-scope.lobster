// Inner blocks confine shadowed bindings to the nested scope
def scoped_totals():
    let total = 10
    var inner_total = 0
    if true:
        let total = 25
        inner_total = total
    return inner_total, total

let inner_val, outer_val = scoped_totals()
assert inner_val == 25 and outer_val == 10
print([inner_val, outer_val])

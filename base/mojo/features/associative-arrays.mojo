from std.collections import Dict


fn lookup_updated_score(name: String) raises -> Int:
    var scores = Dict[String, Int]()
    scores["ada"] = 95
    scores["lin"] = 88
    scores["sam"] = 91
    scores["lin"] = 92
    return scores[name]


fn main() raises:
    print(lookup_updated_score("lin"))
    print(lookup_updated_score("ada"))

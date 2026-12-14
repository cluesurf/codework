module TransitiveClosure

import Relation;

tuple[set[str], bool] reachability() {
    rel[str, str] next = {<"A", "B">, <"B", "C">, <"C", "D">};
    rel[str, str] closed = next+;
    set[str] fromA = closed["A"];
    bool acyclic = {n | <str n, n> <- closed} == {};
    return <fromA, acyclic>;
}

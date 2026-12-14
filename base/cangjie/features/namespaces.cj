// Package csv defines: public func format(items: Array<String>): String { String.join(items, delimiter: ",") }
// Package tsv defines: public func format(items: Array<String>): String { String.join(items, delimiter: "\t") }
package main

import csv
import tsv

main() {
    let items = ["a", "b"]
    println(csv.format(items))
    println(tsv.format(items))
}

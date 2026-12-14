// Packages act as namespaces in Odin: csv/format.odin and tsv/format.odin each export format.
package main

import "core:fmt"
import csv "./csv"
import tsv "./tsv"

main :: proc() {
	fields := [2]string{"a", "b"}
	fmt.println(csv.format(fields[:]))
	fmt.println(tsv.format(fields[:]))
}

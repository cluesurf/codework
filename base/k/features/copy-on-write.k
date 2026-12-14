/ Vector assignment shares backing memory at zero copy cost until mutated.
original:10 20 30
copy:original
copy[0]:99

unchanged:original~10 20 30   / 1
updated:copy~99 20 30         / 1
(original;copy;unchanged;updated)

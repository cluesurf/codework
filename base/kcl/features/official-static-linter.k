# Run the official linter: kcl lint main.k
# Flags unused bindings (e.g. `unusedValue = 5`) and redundant comparisons (`flag == True`).
checkFlag = lambda flag: bool -> bool {
    flag
}

assert checkFlag(True)
assert not checkFlag(False)

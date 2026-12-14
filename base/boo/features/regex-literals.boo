# First-class regex literal compiled to System.Text.RegularExpressions.Regex.
def matchesVersion(text as string) as bool:
    semver = /^\d+\.\d+\.\d+$/
    return text =~ semver

print(matchesVersion("1.4.2"))  # True
print(matchesVersion("v1.4"))   # False

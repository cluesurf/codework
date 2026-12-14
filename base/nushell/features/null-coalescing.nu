def resolve-timeout [timeout: any]: nothing -> int {
  $timeout | default 30
}

print (resolve-timeout null)
print (resolve-timeout 0)
print (resolve-timeout 10)

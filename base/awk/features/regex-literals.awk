function matchesSemver(text) {
  return text ~ /^[0-9]+\.[0-9]+\.[0-9]+$/
}

BEGIN {
  print matchesSemver("1.4.2") ? "true" : "false"
  print matchesSemver("v1.4") ? "true" : "false"
}

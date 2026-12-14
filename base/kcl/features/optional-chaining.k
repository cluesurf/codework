cityOf = lambda user: {str:any} -> str {
    user?.profile?.city or "unknown"
}

assert cityOf({ profile = { city = "Berkeley" } }) == "Berkeley"
assert cityOf({}) == "unknown"

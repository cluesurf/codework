spec "immutable-entities" {
  version "0.1.0"
}

type base_value "Immutable declaration base = 10" {
  status verified
}

type derived_value "Derived declaration next = base + 5" {
  status verified
}

behavior increment_counter "Explicit state transition advancing counter to 2" {
  status   verified
  contract "Reads immutable base_value and models explicit counter step"
  types    [base_value, derived_value]
}

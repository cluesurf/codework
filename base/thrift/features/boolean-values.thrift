// Dedicated bool type distinct from integer fields in Thrift IDL
struct StatusFlags {
  1: required bool isReady = true,
  2: required bool hasError = false,
}

service FlagService {
  bool canProceed(1: required StatusFlags flags),
}

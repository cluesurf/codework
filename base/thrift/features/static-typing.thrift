// Explicit static integer parameter and return types in Thrift IDL
namespace go billing

service PricingService {
  i64 lineTotal(
    1: required i64 unitPrice,
    2: required i64 quantity,
  )
}

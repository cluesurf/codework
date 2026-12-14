type UserId = number & { readonly __brand: 'UserId' }
type OrderId = number & { readonly __brand: 'OrderId' }

const toUserId = (id: number): UserId => id as UserId
const toOrderId = (id: number): OrderId => id as OrderId

function fetchOrder(orderId: OrderId): string {
  return `order-${orderId}`
}

console.log(fetchOrder(toOrderId(7)))
// @ts-expect-error TS2345: UserId is not assignable to OrderId
const wrongUser = toUserId(7)
void wrongUser

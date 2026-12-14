tag order-summary
	prop price = 10
	prop quantity = 3

	get total
		price * quantity

	def render
		<self>
			<span> "Total: {total}"

const order = <order-summary>
const initial = order.total
order.quantity = 5
console.log(initial, order.total)

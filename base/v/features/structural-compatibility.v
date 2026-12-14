interface Labeled {
	label string
}

struct Product {
	label string
	price int
}

fn print_label(item Labeled) string {
	return 'Label is ${item.label}'
}

fn main() {
	product := Product{
		label: 'Tea'
		price: 5
	}
	println(print_label(product))
}

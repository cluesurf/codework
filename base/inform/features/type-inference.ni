"Type Inference"

The Study is a room.

When play begins:
	let values be { 1, 2, 3 };
	let total be 0;
	repeat with item running through values:
		let doubled be item * 2;
		increase total by doubled;
	say "Sum of doubled values: [total][line break]".

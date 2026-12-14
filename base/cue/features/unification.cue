// Structural unification merges partially specified records simultaneously across all fields.
leftTerm: {
	first: int
	second: {
		left:  3
		right: int
	}
}

rightTerm: {
	first: 10
	second: {
		left:  int
		right: 20
	}
}

unified: leftTerm & rightTerm

x: unified.first        // 10
y: unified.second.right // 20
z: unified.second.left  // 3

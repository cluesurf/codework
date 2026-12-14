note
	description: "Binary trees benchmark in Eiffel."

class
	CODE

create
	default_create,
	make_node

feature {NONE} -- Initialization

	make_node (a_left, a_right: detachable CODE)
		do
			left := a_left
			right := a_right
		end

feature -- Access

	left: detachable CODE

	right: detachable CODE

feature -- Computation

	make_tree (a_depth: INTEGER): CODE
			-- Build a complete binary tree of `a_depth`.
		do
			if a_depth <= 0 then
				create Result.make_node (Void, Void)
			else
				create Result.make_node (make_tree (a_depth - 1), make_tree (a_depth - 1))
			end
		end

	check_tree (a_node: CODE): INTEGER_64
			-- Count all nodes in `a_node`.
		do
			if attached a_node.left as l_left and then attached a_node.right as l_right then
				Result := 1 + check_tree (l_left) + check_tree (l_right)
			else
				Result := 1
			end
		ensure
			positive_count: Result >= 1
		end

	run_binary_trees (a_max_depth: INTEGER): ARRAYED_LIST [STRING]
			-- Execute binary tree allocation sweep up to `a_max_depth`.
		local
			l_min_depth, l_eff_max, l_stretch_depth, l_depth, l_count, l_i: INTEGER
			l_stretch: detachable CODE
			l_long_lived: CODE
			l_total: INTEGER_64
		do
			l_min_depth := 4
			l_eff_max := a_max_depth.max (l_min_depth + 2)
			l_stretch_depth := l_eff_max + 1
			create Result.make (16)

			l_stretch := make_tree (l_stretch_depth)
			Result.extend ("stretch tree of depth " + l_stretch_depth.out + "%T check: " + check_tree (l_stretch).out)
			l_stretch := Void

			l_long_lived := make_tree (l_eff_max)
			from
				l_depth := l_min_depth
			until
				l_depth > l_eff_max
			loop
				l_count := {INTEGER} 1 |<< (l_eff_max - l_depth + l_min_depth)
				l_total := 0
				from
					l_i := 1
				until
					l_i > l_count
				loop
					l_total := l_total + check_tree (make_tree (l_depth))
					l_i := l_i + 1
				end
				Result.extend (l_count.out + "%T trees of depth " + l_depth.out + "%T check: " + l_total.out)
				l_depth := l_depth + 2
			end

			Result.extend ("long lived tree of depth " + l_eff_max.out + "%T check: " + check_tree (l_long_lived).out)
		end

end

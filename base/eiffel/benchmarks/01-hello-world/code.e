note
	description: "Pure hello-world class in Eiffel."

class
	CODE

feature -- Access

	greet: STRING
			-- Standard benchmark greeting.
		do
			Result := "Hello, world!"
		ensure
			not_empty: not Result.is_empty
		end

end

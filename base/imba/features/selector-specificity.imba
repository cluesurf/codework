tag save-panel
	css #save c:green
	css .primary c:blue
	css button c:red

	def render
		<self>
			<button#save.primary> "Save"

imba.mount <save-panel>

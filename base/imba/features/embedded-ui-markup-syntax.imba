def UserBadge name, active
	<div.badge data-active=active>
		<span> name

const badge = UserBadge("Ada", true)
console.log(badge.outerHTML)

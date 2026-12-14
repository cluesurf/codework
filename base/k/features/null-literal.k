/ Generic null (::) represents an absent value distinct from "" and 0.
nickname:(::)
displayName:{[value] $[value~(::);"guest";value]}

displayName nickname   / "guest"
displayName "Ada"      / "Ada"
""~(::)                / 0
0~(::)                 / 0

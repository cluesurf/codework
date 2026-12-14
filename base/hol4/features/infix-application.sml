infix 4 divides

fun a divides b = (b mod a = 0)

val dividesTwelve = 3 divides 12
val fiveDividesTwelve = 5 divides 12

val checked = dividesTwelve andalso not fiveDividesTwelve

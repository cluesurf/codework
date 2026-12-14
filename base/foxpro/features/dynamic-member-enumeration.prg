LOCAL user, count, i
user = CREATEOBJECT("Empty")
ADDPROPERTY(user, "id", 7)
ADDPROPERTY(user, "name", "Ada")
ADDPROPERTY(user, "active", .T.)

LOCAL DIMENSION props[1]
count = AMEMBERS(props, user, 0)
ASORT(props)
FOR i = 1 TO count
  ? LOWER(props[i])  && "active", "id", "name"
ENDFOR

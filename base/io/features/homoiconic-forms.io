form := message(2 + 3) deepCopy
operatorMessage := form next

operatorMessage name println // +

operatorMessage setName("*")
doMessage(form) println      // 6

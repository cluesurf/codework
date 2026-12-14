// Anonymous Apex harness invoking deployed CodeworkHello (code.cls)
Integer iterations = 1;
String message = '';
for (Integer i = 0; i < iterations; i++) {
    message = CodeworkHello.greet();
}
System.debug(LoggingLevel.INFO, message);

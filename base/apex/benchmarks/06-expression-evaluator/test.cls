// Anonymous Apex harness invoking deployed CodeworkExpressionEvaluator (code.cls)
List<StaticResource> resources = [SELECT Body FROM StaticResource WHERE Name = 'CodeworkExpressionsInput' LIMIT 1];
String content = resources.isEmpty() ? '(+ 1 2)' : resources[0].Body.toString();
Integer iterations = 1;
List<String> lines = new List<String>();
for (Integer i = 0; i < iterations; i++) {
    lines = CodeworkExpressionEvaluator.evaluateLines(content);
}
System.debug(LoggingLevel.INFO, String.join(lines, '\n'));

// Anonymous Apex harness invoking deployed CodeworkMatrixMultiplication (code.cls)
List<StaticResource> resources = [SELECT Body FROM StaticResource WHERE Name = 'CodeworkMatrixInput' LIMIT 1];
String content = resources.isEmpty() ? '1 1.0 1.0' : resources[0].Body.toString();
CodeworkMatrixMultiplication.MatrixData data = CodeworkMatrixMultiplication.parseMatrices(content);
Integer iterations = 1;
List<String> lines = new List<String>();
for (Integer i = 0; i < iterations; i++) {
    lines = CodeworkMatrixMultiplication.multiplyMatrices(data);
}
System.debug(LoggingLevel.INFO, String.join(lines, '\n'));

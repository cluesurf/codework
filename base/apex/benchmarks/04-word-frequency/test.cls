// Anonymous Apex harness invoking deployed CodeworkWordFrequency (code.cls)
List<StaticResource> resources = [SELECT Body FROM StaticResource WHERE Name = 'CodeworkWordFrequencyInput' LIMIT 1];
String content = resources.isEmpty() ? '' : resources[0].Body.toString();
Integer topN = 10;
Integer iterations = 1;
List<String> lines = new List<String>();
for (Integer i = 0; i < iterations; i++) {
    lines = CodeworkWordFrequency.countWords(content, topN);
}
System.debug(LoggingLevel.INFO, String.join(lines, '\n'));

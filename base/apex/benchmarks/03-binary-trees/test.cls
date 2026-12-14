// Anonymous Apex harness invoking deployed CodeworkBinaryTrees (code.cls)
Integer maxDepth = 10;
Integer iterations = 1;
List<String> lines = new List<String>();
for (Integer i = 0; i < iterations; i++) {
    lines = CodeworkBinaryTrees.runBinaryTrees(maxDepth);
}
System.debug(LoggingLevel.INFO, String.join(lines, '\n'));

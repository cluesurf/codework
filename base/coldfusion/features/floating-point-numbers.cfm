<cfscript>
numeric function circleArea(required numeric radius) {
    return 3.141592653589793 * radius * radius;
}

area = circleArea(2.5);
Double = createObject("java", "java.lang.Double");
inf = Double.POSITIVE_INFINITY;
nan = Double.NaN;
writeOutput(area & ", " & inf & ", " & Double.isNaN(nan));
</cfscript>

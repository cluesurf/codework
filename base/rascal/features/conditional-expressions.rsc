module ConditionalExpr

str classifyTemp(int temp) {
    str tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
    return tier;
}

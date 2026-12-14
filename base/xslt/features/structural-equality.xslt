<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="first">
      <node label="a"><item>1</item><item>2</item></node>
    </xsl:variable>
    <xsl:variable name="second">
      <node label="a"><item>1</item><item>2</item></node>
    </xsl:variable>
    <xsl:variable name="different">
      <node label="a"><item>1</item><item>3</item></node>
    </xsl:variable>
    <xsl:value-of select="(
      deep-equal($first/node, $second/node),
      deep-equal($first/node, $different/node))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

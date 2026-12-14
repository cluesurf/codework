<?xml version="1.0" encoding="UTF-8"?>
<!-- Pairs XSLT 3.0 inline xsl:assert checks with the standard XSpec test suite runner. -->
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:add" as="xs:integer">
    <xsl:param name="left" as="xs:integer"/>
    <xsl:param name="right" as="xs:integer"/>
    <xsl:sequence select="$left + $right"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:assert test="local:add(2, 3) eq 5">adds integers</xsl:assert>
    <xsl:text>pass</xsl:text>
  </xsl:template>
</xsl:stylesheet>

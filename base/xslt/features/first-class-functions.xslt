<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:add-one" as="xs:integer">
    <xsl:param name="number" as="xs:integer"/>
    <xsl:sequence select="$number + 1"/>
  </xsl:function>

  <xsl:function name="local:square" as="xs:integer">
    <xsl:param name="number" as="xs:integer"/>
    <xsl:sequence select="$number * $number"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="operations" as="(function(xs:integer) as xs:integer)*"
      select="(local:add-one#1, local:square#1)"/>
    <xsl:value-of select="fold-left($operations, 3, function($accumulator, $fn) { $fn($accumulator) })"/>
  </xsl:template>
</xsl:stylesheet>

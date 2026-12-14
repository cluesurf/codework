<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:make-adder" as="function(xs:integer) as xs:integer">
    <xsl:param name="offset" as="xs:integer"/>
    <xsl:variable name="captured" as="xs:integer" select="$offset"/>
    <xsl:sequence select="function($value as xs:integer) as xs:integer { $value + $captured }"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="add-seven" select="local:make-adder(7)"/>
    <xsl:variable name="add-ten" select="local:make-adder(10)"/>
    <xsl:value-of select="($add-seven(5), $add-ten(5))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

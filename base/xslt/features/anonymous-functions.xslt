<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:make-adder" as="function(xs:integer) as xs:integer">
    <xsl:param name="step" as="xs:integer"/>
    <xsl:sequence select="function($value as xs:integer) as xs:integer { $value + $step }"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="add-five" select="local:make-adder(5)"/>
    <xsl:value-of select="($add-five(7), local:make-adder(10)(3))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

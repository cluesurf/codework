<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:apply-twice" as="xs:integer">
    <xsl:param name="transform" as="function(xs:integer) as xs:integer"/>
    <xsl:param name="value" as="xs:integer"/>
    <xsl:sequence select="$transform($transform($value))"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="added" select="local:apply-twice(function($x as xs:integer) as xs:integer { $x + 3 }, 4)"/>
    <xsl:variable name="doubled" select="local:apply-twice(function($x as xs:integer) as xs:integer { $x * 2 }, 3)"/>
    <xsl:value-of select="($added, $doubled)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

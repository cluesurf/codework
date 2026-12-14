<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- XPath Function Conversion Rules atomize untyped nodes and promote integers to xs:double. -->
  <xsl:function name="local:walk-distance" as="xs:string">
    <xsl:param name="distance" as="xs:double"/>
    <xsl:sequence select="$distance || 'm'"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="measurement"><meters>12</meters></xsl:variable>
    <xsl:value-of select="(local:walk-distance(5), local:walk-distance($measurement/meters))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

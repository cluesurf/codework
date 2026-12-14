<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:floor-div" as="xs:integer">
    <xsl:param name="dividend" as="xs:integer"/>
    <xsl:param name="divisor" as="xs:integer"/>
    <xsl:sequence select="xs:integer(floor($dividend div $divisor))"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(
      local:floor-div(7, 2),
      local:floor-div(-7, 2),
      local:floor-div(-7, -2),
      -7 idiv 2)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

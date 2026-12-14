<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:first-doubled-over-ten" as="xs:integer?">
    <xsl:param name="numbers" as="xs:integer*"/>
    <xsl:iterate select="$numbers">
      <xsl:if test=". gt 10">
        <xsl:break select=". * 2"/>
      </xsl:if>
    </xsl:iterate>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(
      local:first-doubled-over-ten((3, 7, 12, 19)),
      local:first-doubled-over-ten((1, 2, 11)))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:evaluate-integer" as="xs:integer">
    <xsl:param name="source" as="xs:string"/>
    <xsl:evaluate xpath="$source" as="xs:integer"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:evaluate-integer('6 * 7'), local:evaluate-integer('10 + 5 * 2'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

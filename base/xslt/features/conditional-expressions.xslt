<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:classify" as="xs:string">
    <xsl:param name="temperature" as="xs:integer"/>
    <xsl:variable name="tier" as="xs:string"
      select="if ($temperature ge 30) then 'hot' else if ($temperature ge 15) then 'mild' else 'cold'"/>
    <xsl:sequence select="$tier"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:classify(32), local:classify(20), local:classify(5))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

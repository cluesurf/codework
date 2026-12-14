<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:variable name="MAX_RETRIES" as="xs:integer" static="yes" select="3"/>

  <xsl:function name="local:total-attempts" as="xs:integer">
    <xsl:param name="extra" as="xs:integer"/>
    <xsl:sequence select="$MAX_RETRIES + $extra"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:total-attempts(2)"/>
  </xsl:template>
</xsl:stylesheet>

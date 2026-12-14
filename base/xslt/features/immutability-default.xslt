<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="base" as="xs:integer" select="10"/>
    <xsl:variable name="next" as="xs:integer" select="$base + 5"/>
    <xsl:variable name="count" as="xs:integer">
      <xsl:iterate select="1 to 2">
        <xsl:param name="step" as="xs:integer" select="0"/>
        <xsl:on-completion>
          <xsl:sequence select="$step"/>
        </xsl:on-completion>
        <xsl:next-iteration>
          <xsl:with-param name="step" select="$step + 1"/>
        </xsl:next-iteration>
      </xsl:iterate>
    </xsl:variable>
    <xsl:value-of select="($base, $next, $count)" separator=", "/>
  </xsl:template>
</xsl:stylesheet>

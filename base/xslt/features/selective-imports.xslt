<?xml version="1.0" encoding="UTF-8"?>
<xsl:package name="http://example.com/report" package-version="1.0" version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:stats="http://example.com/stats"
  exclude-result-prefixes="xs stats">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- Accept only stats:min#2 and stats:max#2; calling stats:abs(-3) raises XPST0017. -->
  <xsl:use-package name="http://example.com/stats" package-version="1.0">
    <xsl:accept component="function" names="stats:min#2 stats:max#2" visibility="private"/>
    <xsl:accept component="function" names="*" visibility="hidden"/>
  </xsl:use-package>

  <xsl:template name="xsl:initial-template" visibility="public">
    <xsl:value-of select="(stats:min(3, 7), stats:max(3, 7))" separator="&#10;"/>
  </xsl:template>
</xsl:package>

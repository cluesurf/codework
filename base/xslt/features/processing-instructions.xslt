<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  exclude-result-prefixes="#all">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="document">
      <xsl:processing-instruction name="page-break">mode="always"</xsl:processing-instruction>
      <section>Introduction</section>
    </xsl:variable>
    <xsl:variable name="instruction" select="$document/processing-instruction('page-break')"/>
    <xsl:value-of select="(name($instruction), string($instruction))" separator=" | "/>
  </xsl:template>
</xsl:stylesheet>

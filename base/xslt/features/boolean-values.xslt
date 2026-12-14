<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="is-ready" as="xs:boolean" select="true()"/>
    <xsl:variable name="has-error" as="xs:boolean" select="false()"/>
    <xsl:value-of select="(
      $is-ready and not($has-error),
      not($is-ready) or $has-error,
      false() or (3 gt 5),
      true() instance of xs:boolean,
      1 instance of xs:boolean)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

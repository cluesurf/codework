<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:book="http://example.com/book"
  xmlns:ui="http://example.com/ui"
  exclude-result-prefixes="book ui">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="document">
      <page>
        <book:title>Signals</book:title>
        <ui:title>Catalog</ui:title>
      </page>
    </xsl:variable>
    <xsl:value-of select="($document/page/book:title, $document/page/ui:title)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>

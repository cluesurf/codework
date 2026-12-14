<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  exclude-result-prefixes="#all">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="catalog">
      <catalog version="1">
        <book id="b1">
          <title>Signals</title>
        </book>
      </catalog>
    </xsl:variable>
    <xsl:variable name="book" select="$catalog/catalog/book[1]"/>
    <xsl:value-of select="($book/@id, $book/title)" separator=": "/>
  </xsl:template>
</xsl:stylesheet>

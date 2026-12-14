<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:key name="passing-by-language" match="record[@status = 'pass']" use="@language"/>

  <xsl:template match="/suite">
    <xsl:for-each select="record[@status = 'pass'][generate-id() = generate-id(key('passing-by-language', @language)[1])]">
      <xsl:sort
        select="sum(key('passing-by-language', @language)/median_microseconds) div count(key('passing-by-language', @language))"
        data-type="number"
        order="ascending"/>
      <xsl:sort select="@language" data-type="text" order="ascending"/>

      <xsl:variable name="group" select="key('passing-by-language', @language)/median_microseconds"/>
      <xsl:variable name="count" select="count($group)"/>
      <xsl:variable name="average" select="sum($group) div $count"/>
      <xsl:variable name="lower-rank" select="floor(($count + 1) div 2)"/>
      <xsl:variable name="upper-rank" select="floor(($count + 2) div 2)"/>

      <xsl:variable name="lower-value">
        <xsl:for-each select="$group">
          <xsl:sort select="number(.)" data-type="number" order="ascending"/>
          <xsl:if test="position() = $lower-rank">
            <xsl:value-of select="number(.)"/>
          </xsl:if>
        </xsl:for-each>
      </xsl:variable>

      <xsl:variable name="upper-value">
        <xsl:for-each select="$group">
          <xsl:sort select="number(.)" data-type="number" order="ascending"/>
          <xsl:if test="position() = $upper-rank">
            <xsl:value-of select="number(.)"/>
          </xsl:if>
        </xsl:for-each>
      </xsl:variable>

      <xsl:variable name="median" select="(number($lower-value) + number($upper-value)) div 2"/>

      <xsl:value-of select="@language"/>
      <xsl:text>&#9;</xsl:text>
      <xsl:value-of select="$count"/>
      <xsl:text>&#9;</xsl:text>
      <xsl:value-of select="$average"/>
      <xsl:text>&#9;</xsl:text>
      <xsl:value-of select="$median"/>
      <xsl:text>&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>

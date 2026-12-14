<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:key name="machine-by-id" match="machine" use="@machine_id"/>
  <xsl:key name="assignment-by-language" match="assignment" use="@language"/>

  <xsl:template match="/suite">
    <xsl:variable name="start-language" select="'term'"/>
    <xsl:variable name="machine-id" select="key('assignment-by-language', $start-language)/@machine_id"/>
    <xsl:variable name="machine" select="key('machine-by-id', $machine-id)"/>
    <xsl:call-template name="traverse-frontier">
      <xsl:with-param name="start-language" select="$start-language"/>
      <xsl:with-param name="host" select="$machine/@host"/>
      <xsl:with-param name="architecture" select="$machine/@architecture"/>
      <xsl:with-param name="frontier" select="concat(' ', $start-language, ' ')"/>
      <xsl:with-param name="visited" select="concat(' ', $start-language, ' ')"/>
      <xsl:with-param name="depth" select="1"/>
    </xsl:call-template>
  </xsl:template>

  <xsl:template name="traverse-frontier">
    <xsl:param name="start-language"/>
    <xsl:param name="host"/>
    <xsl:param name="architecture"/>
    <xsl:param name="frontier"/>
    <xsl:param name="visited"/>
    <xsl:param name="depth"/>

    <xsl:variable
      name="candidate-edges"
      select="/suite/dependencies/edge[contains($frontier, concat(' ', @source, ' ')) and not(contains($visited, concat(' ', @target, ' ')))]"/>

    <xsl:variable name="next-frontier">
      <xsl:text> </xsl:text>
      <xsl:for-each select="$candidate-edges">
        <xsl:if test="not(@target = preceding-sibling::edge[contains($frontier, concat(' ', @source, ' ')) and not(contains($visited, concat(' ', @target, ' ')))]/@target)">
          <xsl:value-of select="@target"/>
          <xsl:text> </xsl:text>
        </xsl:if>
      </xsl:for-each>
    </xsl:variable>

    <xsl:if test="normalize-space($next-frontier) != ''">
      <xsl:for-each select="$candidate-edges">
        <xsl:sort select="@target" data-type="text" order="ascending"/>
        <xsl:if test="not(@target = preceding-sibling::edge[contains($frontier, concat(' ', @source, ' ')) and not(contains($visited, concat(' ', @target, ' ')))]/@target)">
          <xsl:value-of select="$start-language"/>
          <xsl:text>&#9;</xsl:text>
          <xsl:value-of select="$host"/>
          <xsl:text>&#9;</xsl:text>
          <xsl:value-of select="$architecture"/>
          <xsl:text>&#9;</xsl:text>
          <xsl:value-of select="@target"/>
          <xsl:text>&#9;</xsl:text>
          <xsl:value-of select="$depth"/>
          <xsl:text>&#10;</xsl:text>
        </xsl:if>
      </xsl:for-each>

      <xsl:call-template name="traverse-frontier">
        <xsl:with-param name="start-language" select="$start-language"/>
        <xsl:with-param name="host" select="$host"/>
        <xsl:with-param name="architecture" select="$architecture"/>
        <xsl:with-param name="frontier" select="$next-frontier"/>
        <xsl:with-param name="visited" select="concat($visited, substring($next-frontier, 2))"/>
        <xsl:with-param name="depth" select="$depth + 1"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>
</xsl:stylesheet>

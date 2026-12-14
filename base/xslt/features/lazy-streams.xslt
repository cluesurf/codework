<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:naturals" as="map(xs:string, item())">
    <xsl:param name="start" as="xs:integer"/>
    <xsl:sequence select="map { 'head': $start, 'tail': function() { local:naturals($start + 1) } }"/>
  </xsl:function>

  <xsl:function name="local:filter-stream" as="map(xs:string, item())">
    <xsl:param name="stream" as="map(xs:string, item())"/>
    <xsl:param name="predicate" as="function(xs:integer) as xs:boolean"/>
    <xsl:sequence select="if ($predicate($stream?head)) then map { 'head': $stream?head, 'tail': function() { local:filter-stream($stream?tail(), $predicate) } } else local:filter-stream($stream?tail(), $predicate)"/>
  </xsl:function>

  <xsl:function name="local:take-stream" as="xs:integer*">
    <xsl:param name="stream" as="map(xs:string, item())"/>
    <xsl:param name="count" as="xs:integer"/>
    <xsl:sequence select="if ($count le 0) then () else ($stream?head, local:take-stream($stream?tail(), $count - 1))"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="evens" select="local:filter-stream(local:naturals(1), function($number as xs:integer) as xs:boolean { $number mod 2 eq 0 })"/>
    <xsl:value-of select="local:take-stream($evens, 4)" separator=", "/>
  </xsl:template>
</xsl:stylesheet>
